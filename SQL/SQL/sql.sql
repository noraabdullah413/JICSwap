/* =====================================================================
   JIC Swap — SQL Server schema (01_schema.sql)
   Exactly the 14 entities of the ERD (Deliverable 2, "JIC Swap ERD"),
   with the ERD's own column names. Table names are the plural snake_case
   of the entity (Order -> orders, because ORDER is a reserved word).
   Columns marked [UI] are the only additions: small fields the approved
   prototypes display or ask for that the ERD has no attribute for.

   Run:  sqlcmd -S 127.0.0.1,1433 -U sa -P 1234 -C -b -i 01_schema.sql
   Then: 02_insert_data.sql
   Delete policy: nothing cascades. Students are blocked (AccountStatus),
   listings become Inactive, announcements are Archived — rows that have
   orders, payments, messages or complaints are never deleted.
   ===================================================================== */
SET ANSI_NULLS ON;
SET QUOTED_IDENTIFIER ON;
SET NOCOUNT ON;
GO

IF DB_ID(N'jicswap_db') IS NULL
    CREATE DATABASE jicswap_db;
GO
USE jicswap_db;
GO

/* ---------------------------------------------------------------------
   1. admins  (ERD: Admin)
   --------------------------------------------------------------------- */
CREATE TABLE dbo.admins (
    AdminID       INT IDENTITY(1,1) NOT NULL,
    FullName      NVARCHAR(100)     NOT NULL,
    Email         VARCHAR(150)      NOT NULL,
    Password      VARCHAR(255)      NOT NULL,          -- bcrypt hash
    PhoneNumber   VARCHAR(12)       NOT NULL,          -- stored 9665XXXXXXXX
    CONSTRAINT PK_admins PRIMARY KEY (AdminID),
    CONSTRAINT UQ_admins_Email UNIQUE (Email),
    CONSTRAINT UQ_admins_Phone UNIQUE (PhoneNumber),
    CONSTRAINT CK_admins_Email CHECK (Email LIKE '%_@rcjy.edu.sa'),
    CONSTRAINT CK_admins_Phone CHECK (PhoneNumber LIKE '9665[0-9][0-9][0-9][0-9][0-9][0-9][0-9][0-9]')
);
GO

/* ---------------------------------------------------------------------
   2. students  (ERD: Student) — every student is both buyer and seller
   --------------------------------------------------------------------- */
CREATE TABLE dbo.students (
    StudentID     INT IDENTITY(1,1) NOT NULL,
    FirstName     NVARCHAR(50)      NOT NULL,
    LastName      NVARCHAR(50)      NOT NULL,
    Username      VARCHAR(20)       NOT NULL,          -- [UI] LP-06 "Choose a username" (shown instead of an ID)
    Email         VARCHAR(150)      NOT NULL,
    Password      VARCHAR(255)      NOT NULL,          -- bcrypt hash
    PhoneNumber   VARCHAR(12)       NOT NULL,          -- stored 9665XXXXXXXX (never shown publicly)
    Major         NVARCHAR(100)     NOT NULL,
    ProfileImage  NVARCHAR(500)     NULL,              -- path under storage/ or URL; NULL = initials avatar
    AccountStatus VARCHAR(10)       NOT NULL CONSTRAINT DF_students_Status DEFAULT ('Active'),
    JoinDate      DATE              NOT NULL CONSTRAINT DF_students_Join DEFAULT (CONVERT(date, SYSDATETIME())),
    CONSTRAINT PK_students PRIMARY KEY (StudentID),
    CONSTRAINT UQ_students_Email UNIQUE (Email),
    CONSTRAINT UQ_students_Username UNIQUE (Username),
    CONSTRAINT UQ_students_Phone UNIQUE (PhoneNumber),
    CONSTRAINT CK_students_Email CHECK (Email LIKE '[0-9][0-9][0-9][0-9][0-9][0-9][0-9][0-9][0-9]@rcjy.edu.sa'),
    CONSTRAINT CK_students_Username CHECK (LEN(Username) BETWEEN 3 AND 20 AND Username NOT LIKE '%[^a-z0-9._]%'),
    CONSTRAINT CK_students_Phone CHECK (PhoneNumber LIKE '9665[0-9][0-9][0-9][0-9][0-9][0-9][0-9][0-9]'),
    CONSTRAINT CK_students_Status CHECK (AccountStatus IN ('Active', 'Blocked'))
);
GO

/* ---------------------------------------------------------------------
   3. categories  (ERD: Category) — managed by an admin
   --------------------------------------------------------------------- */
CREATE TABLE dbo.categories (
    CategoryID    INT IDENTITY(1,1) NOT NULL,
    AdminID       INT               NOT NULL,
    CategoryName  NVARCHAR(60)      NOT NULL,
    Description   NVARCHAR(300)     NULL,
    CategoryType  VARCHAR(10)       NOT NULL,          -- [UI] items vs services (category dropdowns, purple service tiles)
    CONSTRAINT PK_categories PRIMARY KEY (CategoryID),
    CONSTRAINT UQ_categories_Name UNIQUE (CategoryName),
    CONSTRAINT CK_categories_Type CHECK (CategoryType IN ('Item', 'Service')),
    CONSTRAINT FK_categories_admins FOREIGN KEY (AdminID) REFERENCES dbo.admins (AdminID)
);
GO

/* ---------------------------------------------------------------------
   4. listings  (ERD: Listing) — items and services in one entity
   Reference shown in the UI: 'LST-' + YEAR(PostedDate) + '-' + 4-digit ListingID
   --------------------------------------------------------------------- */
CREATE TABLE dbo.listings (
    ListingID           INT IDENTITY(1,1) NOT NULL,
    SellerID            INT               NOT NULL,
    CategoryID          INT               NOT NULL,
    ListingType         VARCHAR(10)       NOT NULL,
    Title               NVARCHAR(100)     NOT NULL,
    Description         NVARCHAR(1500)    NOT NULL,
    Price               DECIMAL(10,2)     NOT NULL,
    ItemCondition       VARCHAR(10)       NULL,        -- items only
    Availability        NVARCHAR(120)     NULL,        -- services only, e.g. 'Sunday to Wednesday, 4:00 – 8:00 PM'
    Status              VARCHAR(10)       NOT NULL CONSTRAINT DF_listings_Status DEFAULT ('Available'),
    IsFeatured          BIT               NOT NULL CONSTRAINT DF_listings_Featured DEFAULT (0),
    FeaturedUntil       DATE              NULL,
    PostedDate          DATETIME2(0)      NOT NULL CONSTRAINT DF_listings_Posted DEFAULT (SYSDATETIME()),
    proof_of_experience NVARCHAR(500)     NULL,        -- services only: grade extract / certificate (path or URL)
    PriceUnit           VARCHAR(10)       NULL,        -- [UI] services: 'Hour' | 'Session' | 'Design' ("SAR 50 / session")
    DeliveredAt         NVARCHAR(100)     NULL,        -- [UI] services: "Delivered at" (UC1-05, UC2-09)
    MeetingPoints       TINYINT           NULL,        -- [UI] items: "Where you can meet buyers" bit mask 1 Library main entrance, 2 Building 15 lobby, 4 Student Services gate
    ViewsCount          INT               NOT NULL CONSTRAINT DF_listings_Views DEFAULT (0),  -- [UI] "Views" (UC2-02, UC2-14)
    ProofVerifiedAt     DATETIME2(0)      NULL,        -- [UI] services: "Verified by the admin" (UC1-05); NULL = waiting for the admin
    CONSTRAINT PK_listings PRIMARY KEY (ListingID),
    CONSTRAINT CK_listings_Type CHECK (ListingType IN ('Item', 'Service')),
    CONSTRAINT CK_listings_Title CHECK (LEN(Title) BETWEEN 10 AND 100),
    CONSTRAINT CK_listings_Price CHECK (Price BETWEEN 1 AND 20000),
    CONSTRAINT CK_listings_Condition CHECK (ItemCondition IN ('New', 'Like New', 'Good', 'Fair')),
    CONSTRAINT CK_listings_Status CHECK (Status IN ('Available', 'Reserved', 'Sold', 'Inactive')),
    CONSTRAINT CK_listings_Unit CHECK (PriceUnit IN ('Hour', 'Session', 'Design')),
    CONSTRAINT CK_listings_Points CHECK (MeetingPoints BETWEEN 1 AND 7),
    CONSTRAINT CK_listings_Views CHECK (ViewsCount >= 0),
    -- item fields only on items, service fields only on services
    CONSTRAINT CK_listings_ItemFields CHECK (
        (ListingType = 'Item'    AND ItemCondition IS NOT NULL AND MeetingPoints IS NOT NULL
                                 AND Availability IS NULL AND PriceUnit IS NULL AND DeliveredAt IS NULL
                                 AND proof_of_experience IS NULL AND ProofVerifiedAt IS NULL)
     OR (ListingType = 'Service' AND ItemCondition IS NULL AND MeetingPoints IS NULL
                                 AND Availability IS NOT NULL AND PriceUnit IS NOT NULL
                                 AND proof_of_experience IS NOT NULL)),
    -- services are booked many times: never Reserved or Sold
    CONSTRAINT CK_listings_ServiceStatus CHECK (ListingType = 'Item' OR Status IN ('Available', 'Inactive')),
    CONSTRAINT CK_listings_Featured CHECK (IsFeatured = 0 OR FeaturedUntil IS NOT NULL),
    CONSTRAINT FK_listings_students   FOREIGN KEY (SellerID)   REFERENCES dbo.students (StudentID),
    CONSTRAINT FK_listings_categories FOREIGN KEY (CategoryID) REFERENCES dbo.categories (CategoryID)
);
CREATE INDEX IX_listings_Browse ON dbo.listings (Status, IsFeatured, PostedDate DESC) INCLUDE (CategoryID, Price, ListingType);
CREATE INDEX IX_listings_Seller ON dbo.listings (SellerID, Status);
GO

/* ---------------------------------------------------------------------
   5. images  (ERD: Images) — 1..N per listing (photos; work samples for services)
   --------------------------------------------------------------------- */
CREATE TABLE dbo.images (
    ImageID     INT IDENTITY(1,1) NOT NULL,
    ListingID   INT               NOT NULL,
    Image       NVARCHAR(500)     NOT NULL,            -- storage path (listings/{id}/…) or URL; first ImageID = cover
    CONSTRAINT PK_images PRIMARY KEY (ImageID),
    CONSTRAINT FK_images_listings FOREIGN KEY (ListingID) REFERENCES dbo.listings (ListingID)
);
CREATE INDEX IX_images_Listing ON dbo.images (ListingID, ImageID);
GO

/* ---------------------------------------------------------------------
   6. orders  (ERD: Order) — a purchase or a booking
   Reference shown in the UI: 'PUR-' + YEAR(OrderDate) + '-' + 4-digit OrderID
   Pending -> Confirmed (seller accepts) -> Completed (buyer confirms receipt) | Cancelled
   --------------------------------------------------------------------- */
CREATE TABLE dbo.orders (
    OrderID        INT IDENTITY(1,1) NOT NULL,
    BuyerID        INT               NOT NULL,
    OrderDate      DATETIME2(0)      NOT NULL CONSTRAINT DF_orders_Date DEFAULT (SYSDATETIME()),
    Amount         DECIMAL(10,2)     NOT NULL,          -- total of the order items (what the buyer pays)
    CommissionFee  DECIMAL(10,2)     NOT NULL,          -- 5% of Amount, deducted from the seller's earnings
    MeetingPoint   VARCHAR(30)       NOT NULL,
    Status         VARCHAR(10)       NOT NULL CONSTRAINT DF_orders_Status DEFAULT ('Pending'),
    CompletedDate  DATETIME2(0)      NULL,
    MeetingTime    DATETIME2(0)      NOT NULL,          -- [UI] "Preferred day and time" (UC1-07 … UC1-09)
    DeliveredDate  DATETIME2(0)      NULL,              -- [UI] seller's "Mark as delivered" (UC2-17)
    CONSTRAINT PK_orders PRIMARY KEY (OrderID),
    CONSTRAINT CK_orders_Amount CHECK (Amount > 0),
    CONSTRAINT CK_orders_Commission CHECK (CommissionFee = ROUND(Amount * 0.05, 2)),
    CONSTRAINT CK_orders_Point CHECK (MeetingPoint IN ('Library main entrance', 'Building 15 lobby', 'Student Services gate')),
    CONSTRAINT CK_orders_Status CHECK (Status IN ('Pending', 'Confirmed', 'Completed', 'Cancelled')),
    CONSTRAINT CK_orders_Completed CHECK ((Status = 'Completed' AND CompletedDate IS NOT NULL AND CompletedDate >= OrderDate)
                                       OR (Status <> 'Completed' AND CompletedDate IS NULL)),
    CONSTRAINT CK_orders_Delivered CHECK (DeliveredDate IS NULL OR (Status IN ('Confirmed', 'Completed') AND DeliveredDate >= OrderDate)),
    CONSTRAINT FK_orders_students FOREIGN KEY (BuyerID) REFERENCES dbo.students (StudentID)
);
CREATE INDEX IX_orders_Buyer ON dbo.orders (BuyerID, OrderDate DESC);
GO

/* ---------------------------------------------------------------------
   7. order_items  (ERD: OrderItem) — Price = listing price when ordered
   --------------------------------------------------------------------- */
CREATE TABLE dbo.order_items (
    OrderItemID  INT IDENTITY(1,1) NOT NULL,
    OrderID      INT               NOT NULL,
    ListingID    INT               NOT NULL,
    Price        DECIMAL(10,2)     NOT NULL,
    CONSTRAINT PK_order_items PRIMARY KEY (OrderItemID),
    CONSTRAINT UQ_order_items UNIQUE (OrderID, ListingID),
    CONSTRAINT CK_order_items_Price CHECK (Price BETWEEN 1 AND 20000),
    CONSTRAINT FK_order_items_orders   FOREIGN KEY (OrderID)   REFERENCES dbo.orders (OrderID),
    CONSTRAINT FK_order_items_listings FOREIGN KEY (ListingID) REFERENCES dbo.listings (ListingID)
);
CREATE INDEX IX_order_items_Listing ON dbo.order_items (ListingID);
GO

/* ---------------------------------------------------------------------
   8. payments  (ERD: Payment) — one per order, or a SAR 15 featured fee per listing
   Order payment:    PaymentType 'Order',        OrderID set,  ListingID NULL
   Featured fee:     PaymentType 'Featured fee', ListingID set, OrderID NULL
   --------------------------------------------------------------------- */
CREATE TABLE dbo.payments (
    PaymentID        INT IDENTITY(1,1) NOT NULL,
    OrderID          INT               NULL,
    ListingID        INT               NULL,
    PaymentType      VARCHAR(15)       NOT NULL,
    PaymentMethod    VARCHAR(20)       NOT NULL,
    Amount           DECIMAL(10,2)     NOT NULL,
    ReferenceNumber  VARCHAR(30)       NULL,            -- Moyasar 'MOY-XXXXXXXX'; cash 'CASH-PUR-YYYY-NNNN' once collected
    PaymentDate      DATETIME2(0)      NOT NULL CONSTRAINT DF_payments_Date DEFAULT (SYSDATETIME()),
    Status           VARCHAR(10)       NOT NULL CONSTRAINT DF_payments_Status DEFAULT ('Pending'),
    CONSTRAINT PK_payments PRIMARY KEY (PaymentID),
    CONSTRAINT CK_payments_Type CHECK (PaymentType IN ('Order', 'Featured fee')),
    CONSTRAINT CK_payments_Method CHECK (PaymentMethod IN ('Digital wallet', 'Apple Pay', 'Bank transfer', 'Cash on delivery')),
    CONSTRAINT CK_payments_Status CHECK (Status IN ('Pending', 'Paid', 'Failed', 'Refunded', 'Cancelled')),
    CONSTRAINT CK_payments_Amount CHECK (Amount > 0),
    CONSTRAINT CK_payments_Target CHECK (
        (PaymentType = 'Order'        AND OrderID IS NOT NULL AND ListingID IS NULL)
     OR (PaymentType = 'Featured fee' AND ListingID IS NOT NULL AND OrderID IS NULL
                                      AND Amount = 15.00 AND PaymentMethod <> 'Cash on delivery')),
    CONSTRAINT CK_payments_Reference CHECK (Status NOT IN ('Paid', 'Refunded') OR ReferenceNumber IS NOT NULL),
    CONSTRAINT FK_payments_orders   FOREIGN KEY (OrderID)   REFERENCES dbo.orders (OrderID),
    CONSTRAINT FK_payments_listings FOREIGN KEY (ListingID) REFERENCES dbo.listings (ListingID)
);
-- Order ||--|| Payment : one payment row per order (a retry updates the same row)
CREATE UNIQUE INDEX UX_payments_Order ON dbo.payments (OrderID) WHERE OrderID IS NOT NULL;
CREATE UNIQUE INDEX UX_payments_Reference ON dbo.payments (ReferenceNumber) WHERE ReferenceNumber IS NOT NULL;
CREATE INDEX IX_payments_Listing ON dbo.payments (ListingID) WHERE ListingID IS NOT NULL;
GO

/* ---------------------------------------------------------------------
   9. reviews  (ERD: Review) — 0..1 per completed order
   --------------------------------------------------------------------- */
CREATE TABLE dbo.reviews (
    ReviewID    INT IDENTITY(1,1) NOT NULL,
    OrderID     INT               NOT NULL,
    Rating      INT               NOT NULL,
    Comment     NVARCHAR(500)     NULL,
    ReviewDate  DATETIME2(0)      NOT NULL CONSTRAINT DF_reviews_Date DEFAULT (SYSDATETIME()),
    CONSTRAINT PK_reviews PRIMARY KEY (ReviewID),
    CONSTRAINT UQ_reviews_Order UNIQUE (OrderID),
    CONSTRAINT CK_reviews_Rating CHECK (Rating BETWEEN 1 AND 5),
    CONSTRAINT FK_reviews_orders FOREIGN KEY (OrderID) REFERENCES dbo.orders (OrderID)
);
GO

/* ---------------------------------------------------------------------
   10. return_requests  (ERD: ReturnRequest) — 0..1 per order, within 3 days of CompletedDate
   --------------------------------------------------------------------- */
CREATE TABLE dbo.return_requests (
    ReturnID       INT IDENTITY(1,1) NOT NULL,
    OrderID        INT               NOT NULL,
    AdminID        INT               NULL,              -- set when an admin decides
    Reason         NVARCHAR(500)     NOT NULL,
    EvidenceImage  NVARCHAR(500)     NOT NULL,
    RefundAmount   DECIMAL(10,2)     NULL,              -- set when Approved
    RequestDate    DATETIME2(0)      NOT NULL CONSTRAINT DF_returns_Date DEFAULT (SYSDATETIME()),
    Status         VARCHAR(10)       NOT NULL CONSTRAINT DF_returns_Status DEFAULT ('Pending'),
    CONSTRAINT PK_return_requests PRIMARY KEY (ReturnID),
    CONSTRAINT UQ_return_requests_Order UNIQUE (OrderID),
    CONSTRAINT CK_returns_Status CHECK (Status IN ('Pending', 'Approved', 'Rejected')),
    CONSTRAINT CK_returns_Decision CHECK ((Status = 'Pending'  AND AdminID IS NULL AND RefundAmount IS NULL)
                                       OR (Status = 'Approved' AND AdminID IS NOT NULL AND RefundAmount > 0)
                                       OR (Status = 'Rejected' AND AdminID IS NOT NULL AND RefundAmount IS NULL)),
    CONSTRAINT FK_returns_orders FOREIGN KEY (OrderID) REFERENCES dbo.orders (OrderID),
    CONSTRAINT FK_returns_admins FOREIGN KEY (AdminID) REFERENCES dbo.admins (AdminID)
);
GO

/* ---------------------------------------------------------------------
   11. messages  (ERD: Message) — chat between two students about one listing
   --------------------------------------------------------------------- */
CREATE TABLE dbo.messages (
    MessageID   INT IDENTITY(1,1) NOT NULL,
    SenderID    INT               NOT NULL,
    ReceiverID  INT               NOT NULL,
    ListingID   INT               NOT NULL,
    Content     NVARCHAR(1000)    NOT NULL,
    SentDate    DATETIME2(0)      NOT NULL CONSTRAINT DF_messages_Date DEFAULT (SYSDATETIME()),
    IsRead      BIT               NOT NULL CONSTRAINT DF_messages_Read DEFAULT (0),
    CONSTRAINT PK_messages PRIMARY KEY (MessageID),
    CONSTRAINT CK_messages_Self CHECK (SenderID <> ReceiverID),
    CONSTRAINT FK_messages_sender   FOREIGN KEY (SenderID)   REFERENCES dbo.students (StudentID),
    CONSTRAINT FK_messages_receiver FOREIGN KEY (ReceiverID) REFERENCES dbo.students (StudentID),
    CONSTRAINT FK_messages_listings FOREIGN KEY (ListingID)  REFERENCES dbo.listings (ListingID)
);
CREATE INDEX IX_messages_Receiver ON dbo.messages (ReceiverID, IsRead);
CREATE INDEX IX_messages_Thread ON dbo.messages (ListingID, SentDate);
GO

/* ---------------------------------------------------------------------
   12. favourites  (ERD: Favourite)
   --------------------------------------------------------------------- */
CREATE TABLE dbo.favourites (
    FavouriteID  INT IDENTITY(1,1) NOT NULL,
    StudentID    INT               NOT NULL,
    ListingID    INT               NOT NULL,
    DateAdded    DATETIME2(0)      NOT NULL CONSTRAINT DF_favourites_Date DEFAULT (SYSDATETIME()),
    CONSTRAINT PK_favourites PRIMARY KEY (FavouriteID),
    CONSTRAINT UQ_favourites UNIQUE (StudentID, ListingID),
    CONSTRAINT FK_favourites_students FOREIGN KEY (StudentID) REFERENCES dbo.students (StudentID),
    CONSTRAINT FK_favourites_listings FOREIGN KEY (ListingID) REFERENCES dbo.listings (ListingID)
);
GO

/* ---------------------------------------------------------------------
   13. complaints  (ERD: Complaint) — about a listing, a service or a user
   --------------------------------------------------------------------- */
CREATE TABLE dbo.complaints (
    ComplaintID  INT IDENTITY(1,1) NOT NULL,
    ReporterID   INT               NOT NULL,
    StudentID    INT               NOT NULL,            -- the student the complaint is about (seller of the listing for Listing/Service)
    ListingID    INT               NULL,                -- required for Listing / Service complaints
    AdminID      INT               NULL,                -- set when an admin takes it
    ReportType   VARCHAR(10)       NOT NULL,
    Reason       NVARCHAR(100)     NOT NULL,
    Description  NVARCHAR(1000)    NOT NULL,
    ReportDate   DATETIME2(0)      NOT NULL CONSTRAINT DF_complaints_Date DEFAULT (SYSDATETIME()),
    Status       VARCHAR(15)       NOT NULL CONSTRAINT DF_complaints_Status DEFAULT ('Pending'),
    ActionTaken  NVARCHAR(300)     NULL,
    CONSTRAINT PK_complaints PRIMARY KEY (ComplaintID),
    CONSTRAINT CK_complaints_Type CHECK (ReportType IN ('Listing', 'Service', 'User')),
    CONSTRAINT CK_complaints_Status CHECK (Status IN ('Pending', 'Under Review', 'Resolved', 'Dismissed')),
    CONSTRAINT CK_complaints_Self CHECK (ReporterID <> StudentID),
    CONSTRAINT CK_complaints_Listing CHECK (ReportType = 'User' OR ListingID IS NOT NULL),
    CONSTRAINT CK_complaints_Admin CHECK ((Status = 'Pending' AND AdminID IS NULL AND ActionTaken IS NULL)
                                       OR (Status = 'Under Review' AND AdminID IS NOT NULL AND ActionTaken IS NULL)
                                       OR (Status IN ('Resolved', 'Dismissed') AND AdminID IS NOT NULL AND ActionTaken IS NOT NULL)),
    CONSTRAINT FK_complaints_reporter FOREIGN KEY (ReporterID) REFERENCES dbo.students (StudentID),
    CONSTRAINT FK_complaints_student  FOREIGN KEY (StudentID)  REFERENCES dbo.students (StudentID),
    CONSTRAINT FK_complaints_listings FOREIGN KEY (ListingID)  REFERENCES dbo.listings (ListingID),
    CONSTRAINT FK_complaints_admins   FOREIGN KEY (AdminID)    REFERENCES dbo.admins (AdminID)
);
CREATE INDEX IX_complaints_Status ON dbo.complaints (Status, ReportDate DESC);
GO

/* ---------------------------------------------------------------------
   14. announcements  (ERD: Announcement)
   Reference shown in the UI: 'ANN-' + YEAR(PostedDate) + '-' + 3-digit AnnouncementID
   --------------------------------------------------------------------- */
CREATE TABLE dbo.announcements (
    AnnouncementID  INT IDENTITY(1,1) NOT NULL,
    AdminID         INT               NOT NULL,
    Title           NVARCHAR(150)     NOT NULL,
    Message         NVARCHAR(2000)    NOT NULL,
    PostedDate      DATETIME2(0)      NOT NULL CONSTRAINT DF_announcements_Date DEFAULT (SYSDATETIME()),
    Status          VARCHAR(10)       NOT NULL CONSTRAINT DF_announcements_Status DEFAULT ('Active'),
    CONSTRAINT PK_announcements PRIMARY KEY (AnnouncementID),
    CONSTRAINT CK_announcements_Status CHECK (Status IN ('Active', 'Archived')),
    CONSTRAINT FK_announcements_admins FOREIGN KEY (AdminID) REFERENCES dbo.admins (AdminID)
);
GO

PRINT 'jicswap_db: 14 tables created.';
GO
