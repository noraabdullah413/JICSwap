 
using Microsoft.EntityFrameworkCore;
using JicSwap.Models;

namespace JicSwap.Data;

 




public class AppDbContext : DbContext
{
    public AppDbContext(DbContextOptions<AppDbContext> options) : base(options)
    {
    }

    public DbSet<Admin> Admins => Set<Admin>();
    public DbSet<Announcement> Announcements => Set<Announcement>();
    public DbSet<Category> Categories => Set<Category>();
    public DbSet<Complaint> Complaints => Set<Complaint>();
    public DbSet<Favourite> Favourites => Set<Favourite>();
    public DbSet<Image> Images => Set<Image>();
    public DbSet<Listing> Listings => Set<Listing>();
    public DbSet<Message> Messages => Set<Message>();
    public DbSet<Order> Orders => Set<Order>();
    public DbSet<OrderItem> OrderItems => Set<OrderItem>();
    public DbSet<Payment> Payments => Set<Payment>();
    public DbSet<ReturnRequest> ReturnRequests => Set<ReturnRequest>();
    public DbSet<Review> Reviews => Set<Review>();
    public DbSet<Student> Students => Set<Student>();

     
    public DbSet<FailedJob> FailedJobs => Set<FailedJob>();

    protected override void OnModelCreating(ModelBuilder b)
    {
        base.OnModelCreating(b);

         

         
        b.Entity<Admin>(e =>
        {
            e.ToTable("admins", t =>
            {
                t.HasCheckConstraint("CK_admins_Email", "[Email] like '%_@jic.edu.sa'");
                t.HasCheckConstraint("CK_admins_Phone", "[PhoneNumber] like '9665[0-9][0-9][0-9][0-9][0-9][0-9][0-9][0-9]'");
            });
            e.HasKey(x => x.AdminID).HasName("PK_admins");
            e.HasIndex(x => x.Email).IsUnique().HasDatabaseName("UQ_admins_Email");
            e.HasIndex(x => x.PhoneNumber).IsUnique().HasDatabaseName("UQ_admins_Phone");
            e.Property(x => x.FullName).HasMaxLength(100).IsUnicode(true);
            e.Property(x => x.Email).HasMaxLength(150).IsUnicode(false);
            e.Property(x => x.Password).HasMaxLength(255).IsUnicode(false);
            e.Property(x => x.PhoneNumber).HasMaxLength(12).IsUnicode(false);
        });

         
        b.Entity<Student>(e =>
        {
            e.ToTable("students", t =>
            {
                t.HasCheckConstraint("CK_students_Email", "[Email] like '%_@jic.edu.sa'");
                t.HasCheckConstraint("CK_students_Phone", "[PhoneNumber] like '9665[0-9][0-9][0-9][0-9][0-9][0-9][0-9][0-9]'");
                t.HasCheckConstraint("CK_students_Status", "[AccountStatus]='Blocked' OR [AccountStatus]='Active'");
                t.HasCheckConstraint("CK_students_Username", "len([Username])>=(3) AND len([Username])<=(20) AND NOT [Username] like '%[^a-z0-9._]%'");
            });
            e.HasKey(x => x.StudentID).HasName("PK_students");
            e.HasIndex(x => x.Email).IsUnique().HasDatabaseName("UQ_students_Email");
            e.HasIndex(x => x.PhoneNumber).IsUnique().HasDatabaseName("UQ_students_Phone");
            e.HasIndex(x => x.Username).IsUnique().HasDatabaseName("UQ_students_Username");
            e.Property(x => x.FirstName).HasMaxLength(50).IsUnicode(true);
            e.Property(x => x.LastName).HasMaxLength(50).IsUnicode(true);
            e.Property(x => x.Username).HasMaxLength(20).IsUnicode(false);
            e.Property(x => x.Email).HasMaxLength(150).IsUnicode(false);
            e.Property(x => x.Password).HasMaxLength(255).IsUnicode(false);
            e.Property(x => x.PhoneNumber).HasMaxLength(12).IsUnicode(false);
            e.Property(x => x.Major).HasMaxLength(100).IsUnicode(true);
            e.Property(x => x.ProfileImage).HasMaxLength(500).IsUnicode(true);
            e.Property(x => x.AccountStatus).HasMaxLength(10).IsUnicode(false).HasDefaultValue("Active");
            e.Property(x => x.JoinDate).HasColumnType("date").HasDefaultValueSql("CONVERT([date],sysdatetime())");

            e.HasMany(x => x.Listings).WithOne(l => l.Seller).HasForeignKey(l => l.SellerID).HasConstraintName("FK_listings_students").OnDelete(DeleteBehavior.NoAction);
            e.HasMany(x => x.Orders).WithOne(o => o.Buyer).HasForeignKey(o => o.BuyerID).HasConstraintName("FK_orders_students").OnDelete(DeleteBehavior.NoAction);
            e.HasMany(x => x.Favourites).WithOne(f => f.Student).HasForeignKey(f => f.StudentID).HasConstraintName("FK_favourites_students").OnDelete(DeleteBehavior.NoAction);
        });

         
        b.Entity<Category>(e =>
        {
            e.ToTable("categories", t => t.HasCheckConstraint("CK_categories_Type", "[CategoryType]='Service' OR [CategoryType]='Item'"));
            e.HasKey(x => x.CategoryID).HasName("PK_categories");
            e.HasIndex(x => x.CategoryName).IsUnique().HasDatabaseName("UQ_categories_Name");
            e.Property(x => x.CategoryName).HasMaxLength(60).IsUnicode(true);
            e.Property(x => x.Description).HasMaxLength(300).IsUnicode(true);
            e.Property(x => x.CategoryType).HasMaxLength(10).IsUnicode(false);

            e.HasOne(x => x.Admin).WithMany().HasForeignKey(x => x.AdminID).HasConstraintName("FK_categories_admins").OnDelete(DeleteBehavior.NoAction);
            e.HasMany(x => x.Listings).WithOne(l => l.Category).HasForeignKey(l => l.CategoryID).HasConstraintName("FK_listings_categories").OnDelete(DeleteBehavior.NoAction);
        });

         
        b.Entity<Listing>(e =>
        {
            e.ToTable("listings", t =>
            {
                t.HasCheckConstraint("CK_listings_Condition", "[ItemCondition]='Fair' OR [ItemCondition]='Good' OR [ItemCondition]='Like New' OR [ItemCondition]='New'");
                t.HasCheckConstraint("CK_listings_Featured", "[IsFeatured]=(0) OR [FeaturedUntil] IS NOT NULL");
                t.HasCheckConstraint("CK_listings_ItemFields", "[ListingType]='Item' AND [ItemCondition] IS NOT NULL AND [MeetingPoints] IS NOT NULL AND [Availability] IS NULL AND [PriceUnit] IS NULL AND [DeliveredAt] IS NULL AND [proof_of_experience] IS NULL AND [ProofVerifiedAt] IS NULL OR [ListingType]='Service' AND [ItemCondition] IS NULL AND [MeetingPoints] IS NULL AND [Availability] IS NOT NULL AND [PriceUnit] IS NOT NULL AND [proof_of_experience] IS NOT NULL");
                t.HasCheckConstraint("CK_listings_Points", "[MeetingPoints]>=(1) AND [MeetingPoints]<=(7)");
                t.HasCheckConstraint("CK_listings_Price", "[Price]>=(1) AND [Price]<=(20000)");
                t.HasCheckConstraint("CK_listings_ServiceStatus", "[ListingType]='Item' OR ([Status]='Inactive' OR [Status]='Available')");
                t.HasCheckConstraint("CK_listings_Status", "[Status]='Inactive' OR [Status]='Sold' OR [Status]='Reserved' OR [Status]='Available'");
                t.HasCheckConstraint("CK_listings_Title", "len([Title])>=(10) AND len([Title])<=(100)");
                t.HasCheckConstraint("CK_listings_Type", "[ListingType]='Service' OR [ListingType]='Item'");
                t.HasCheckConstraint("CK_listings_Unit", "[PriceUnit]='Design' OR [PriceUnit]='Session' OR [PriceUnit]='Hour'");
                t.HasCheckConstraint("CK_listings_Views", "[ViewsCount]>=(0)");
            });
            e.HasKey(x => x.ListingID).HasName("PK_listings");
            e.HasIndex(x => new { x.CategoryID, x.Price, x.ListingType, x.Status, x.IsFeatured, x.PostedDate }).HasDatabaseName("IX_listings_Browse");
            e.HasIndex(x => new { x.SellerID, x.Status }).HasDatabaseName("IX_listings_Seller");
            e.Property(x => x.ListingType).HasMaxLength(10).IsUnicode(false);
            e.Property(x => x.Title).HasMaxLength(100).IsUnicode(true);
            e.Property(x => x.Description).HasMaxLength(1500).IsUnicode(true);
            e.Property(x => x.Price).HasColumnType("decimal(10,2)");
            e.Property(x => x.ItemCondition).HasMaxLength(10).IsUnicode(false);
            e.Property(x => x.Availability).HasMaxLength(120).IsUnicode(true);
            e.Property(x => x.Status).HasMaxLength(10).IsUnicode(false).HasDefaultValue("Available");
            e.Property(x => x.IsFeatured).HasDefaultValue(false);
            e.Property(x => x.FeaturedUntil).HasColumnType("date");
            e.Property(x => x.PostedDate).HasColumnType("datetime2").HasDefaultValueSql("sysdatetime()");
            e.Property(x => x.ProofOfExperience).HasColumnName("proof_of_experience").HasMaxLength(500).IsUnicode(true);
            e.Property(x => x.PriceUnit).HasMaxLength(10).IsUnicode(false);
            e.Property(x => x.DeliveredAt).HasMaxLength(100).IsUnicode(true);
            e.Property(x => x.MeetingPoints).HasColumnType("tinyint");
            e.Property(x => x.ViewsCount).HasDefaultValue(0);
            e.Property(x => x.ProofVerifiedAt).HasColumnType("datetime2");

             
            e.HasMany(x => x.Images).WithOne(i => i.Listing).HasForeignKey(i => i.ListingID).HasConstraintName("FK_images_listings").OnDelete(DeleteBehavior.NoAction);
            e.HasMany(x => x.OrderItems).WithOne(i => i.Listing).HasForeignKey(i => i.ListingID).HasConstraintName("FK_order_items_listings").OnDelete(DeleteBehavior.NoAction);
            e.HasMany(x => x.Favourites).WithOne(f => f.Listing).HasForeignKey(f => f.ListingID).HasConstraintName("FK_favourites_listings").OnDelete(DeleteBehavior.NoAction);
            e.HasMany(x => x.Messages).WithOne(m => m.Listing).HasForeignKey(m => m.ListingID).HasConstraintName("FK_messages_listings").OnDelete(DeleteBehavior.NoAction);
            e.HasMany(x => x.Complaints).WithOne(c => c.Listing).HasForeignKey(c => c.ListingID).HasConstraintName("FK_complaints_listings").OnDelete(DeleteBehavior.NoAction);
            e.HasMany(x => x.Payments).WithOne(p => p.Listing).HasForeignKey(p => p.ListingID).HasConstraintName("FK_payments_listings").OnDelete(DeleteBehavior.NoAction);
        });

         
        b.Entity<Announcement>(e =>
        {
            e.ToTable("announcements", t => t.HasCheckConstraint("CK_announcements_Status", "[Status]='Archived' OR [Status]='Active'"));
            e.HasKey(x => x.AnnouncementID).HasName("PK_announcements");
            e.Property(x => x.Title).HasMaxLength(150).IsUnicode(true);
            e.Property(x => x.Message).HasMaxLength(2000).IsUnicode(true);
            e.Property(x => x.PostedDate).HasColumnType("datetime2").HasDefaultValueSql("sysdatetime()");
            e.Property(x => x.Status).HasMaxLength(10).IsUnicode(false).HasDefaultValue("Active");
            e.HasOne(x => x.Admin).WithMany().HasForeignKey(x => x.AdminID).HasConstraintName("FK_announcements_admins").OnDelete(DeleteBehavior.NoAction);
        });

         
        b.Entity<Complaint>(e =>
        {
            e.ToTable("complaints", t =>
            {
                t.HasCheckConstraint("CK_complaints_Admin", "[Status]='Pending' AND [AdminID] IS NULL AND [ActionTaken] IS NULL OR [Status]='Under Review' AND [AdminID] IS NOT NULL AND [ActionTaken] IS NULL OR ([Status]='Dismissed' OR [Status]='Resolved') AND [AdminID] IS NOT NULL AND [ActionTaken] IS NOT NULL");
                t.HasCheckConstraint("CK_complaints_Listing", "[ReportType]='User' OR [ListingID] IS NOT NULL");
                t.HasCheckConstraint("CK_complaints_Self", "[ReporterID]<>[StudentID]");
                t.HasCheckConstraint("CK_complaints_Status", "[Status]='Dismissed' OR [Status]='Resolved' OR [Status]='Under Review' OR [Status]='Pending'");
                t.HasCheckConstraint("CK_complaints_Type", "[ReportType]='User' OR [ReportType]='Service' OR [ReportType]='Listing'");
            });
            e.HasKey(x => x.ComplaintID).HasName("PK_complaints");
            e.HasIndex(x => new { x.Status, x.ReportDate }).HasDatabaseName("IX_complaints_Status");
            e.Property(x => x.ReportType).HasMaxLength(10).IsUnicode(false);
            e.Property(x => x.Reason).HasMaxLength(100).IsUnicode(true);
            e.Property(x => x.Description).HasMaxLength(1000).IsUnicode(true);
            e.Property(x => x.ReportDate).HasColumnType("datetime2").HasDefaultValueSql("sysdatetime()");
            e.Property(x => x.Status).HasMaxLength(15).IsUnicode(false).HasDefaultValue("Pending");
            e.Property(x => x.ActionTaken).HasMaxLength(300).IsUnicode(true);

             
            e.HasOne(x => x.Reporter).WithMany().HasForeignKey(x => x.ReporterID).HasConstraintName("FK_complaints_reporter").OnDelete(DeleteBehavior.NoAction);
            e.HasOne(x => x.Student).WithMany().HasForeignKey(x => x.StudentID).HasConstraintName("FK_complaints_student").OnDelete(DeleteBehavior.NoAction);
            e.HasOne(x => x.Admin).WithMany().HasForeignKey(x => x.AdminID).HasConstraintName("FK_complaints_admins").OnDelete(DeleteBehavior.NoAction);
        });

         
        b.Entity<Favourite>(e =>
        {
            e.HasKey(x => x.FavouriteID).HasName("PK_favourites");
            e.HasIndex(x => new { x.StudentID, x.ListingID }).IsUnique().HasDatabaseName("UQ_favourites");
            e.Property(x => x.DateAdded).HasColumnType("datetime2").HasDefaultValueSql("sysdatetime()");
        });

         
        b.Entity<Image>(e =>
        {
            e.HasKey(x => x.ImageID).HasName("PK_images");
            e.HasIndex(x => new { x.ListingID, x.ImageID }).HasDatabaseName("IX_images_Listing");
            e.Property(x => x.ImagePath).HasColumnName("Image").HasMaxLength(500).IsUnicode(true);
        });

         
        b.Entity<Message>(e =>
        {
            e.ToTable("messages", t => t.HasCheckConstraint("CK_messages_Self", "[SenderID]<>[ReceiverID]"));
            e.HasKey(x => x.MessageID).HasName("PK_messages");
            e.HasIndex(x => new { x.ReceiverID, x.IsRead }).HasDatabaseName("IX_messages_Receiver");
            e.HasIndex(x => new { x.ListingID, x.SentDate }).HasDatabaseName("IX_messages_Thread");
            e.Property(x => x.Content).HasMaxLength(1000).IsUnicode(true);
            e.Property(x => x.SentDate).HasColumnType("datetime2").HasDefaultValueSql("sysdatetime()");
            e.Property(x => x.IsRead).HasDefaultValue(false);

            e.HasOne(x => x.Sender).WithMany().HasForeignKey(x => x.SenderID).HasConstraintName("FK_messages_sender").OnDelete(DeleteBehavior.NoAction);
            e.HasOne(x => x.Receiver).WithMany().HasForeignKey(x => x.ReceiverID).HasConstraintName("FK_messages_receiver").OnDelete(DeleteBehavior.NoAction);
        });

         
        b.Entity<Order>(e =>
        {
            e.ToTable("orders", t =>
            {
                t.HasCheckConstraint("CK_orders_Amount", "[Amount]>(0)");
                t.HasCheckConstraint("CK_orders_Commission", "[CommissionFee]=round([Amount]*(0.05),(2))");
                t.HasCheckConstraint("CK_orders_Completed", "[Status]='Completed' AND [CompletedDate] IS NOT NULL AND [CompletedDate]>=[OrderDate] OR [Status]<>'Completed' AND [CompletedDate] IS NULL");
                t.HasCheckConstraint("CK_orders_Delivered", "[DeliveredDate] IS NULL OR ([Status]='Completed' OR [Status]='Confirmed') AND [DeliveredDate]>=[OrderDate]");
                t.HasCheckConstraint("CK_orders_Point", "[MeetingPoint]='Student Services gate' OR [MeetingPoint]='Building 15 lobby' OR [MeetingPoint]='Library main entrance'");
                t.HasCheckConstraint("CK_orders_Status", "[Status]='Cancelled' OR [Status]='Completed' OR [Status]='Confirmed' OR [Status]='Pending'");
            });
            e.HasKey(x => x.OrderID).HasName("PK_orders");
            e.HasIndex(x => new { x.BuyerID, x.OrderDate }).HasDatabaseName("IX_orders_Buyer");
            e.Property(x => x.OrderDate).HasColumnType("datetime2").HasDefaultValueSql("sysdatetime()");
            e.Property(x => x.Amount).HasColumnType("decimal(10,2)");
            e.Property(x => x.CommissionFee).HasColumnType("decimal(10,2)");
            e.Property(x => x.MeetingPoint).HasMaxLength(30).IsUnicode(false);
            e.Property(x => x.Status).HasMaxLength(10).IsUnicode(false).HasDefaultValue("Pending");
            e.Property(x => x.CompletedDate).HasColumnType("datetime2");
            e.Property(x => x.MeetingTime).HasColumnType("datetime2");
            e.Property(x => x.DeliveredDate).HasColumnType("datetime2");

             
            e.HasMany(x => x.Items).WithOne(i => i.Order).HasForeignKey(i => i.OrderID).HasConstraintName("FK_order_items_orders").OnDelete(DeleteBehavior.NoAction);
             
            e.HasOne(x => x.Payment).WithOne(p => p.Order).HasForeignKey<Payment>(p => p.OrderID).HasConstraintName("FK_payments_orders").OnDelete(DeleteBehavior.NoAction);
            e.HasOne(x => x.Review).WithOne(r => r.Order).HasForeignKey<Review>(r => r.OrderID).HasConstraintName("FK_reviews_orders").OnDelete(DeleteBehavior.NoAction);
            e.HasOne(x => x.ReturnRequest).WithOne(r => r.Order).HasForeignKey<ReturnRequest>(r => r.OrderID).HasConstraintName("FK_returns_orders").OnDelete(DeleteBehavior.NoAction);
        });

         
        b.Entity<OrderItem>(e =>
        {
            e.ToTable("order_items", t => t.HasCheckConstraint("CK_order_items_Price", "[Price]>=(1) AND [Price]<=(20000)"));
            e.HasKey(x => x.OrderItemID).HasName("PK_order_items");
            e.HasIndex(x => new { x.OrderID, x.ListingID }).IsUnique().HasDatabaseName("UQ_order_items");
            e.HasIndex(x => x.ListingID).HasDatabaseName("IX_order_items_Listing");
            e.Property(x => x.Price).HasColumnType("decimal(10,2)");
        });

         
        b.Entity<Payment>(e =>
        {
            e.ToTable("payments", t =>
            {
                t.HasCheckConstraint("CK_payments_Amount", "[Amount]>(0)");
                t.HasCheckConstraint("CK_payments_Method", "[PaymentMethod]='Cash on delivery' OR [PaymentMethod]='Bank transfer' OR [PaymentMethod]='Apple Pay' OR [PaymentMethod]='Digital wallet'");
                t.HasCheckConstraint("CK_payments_Reference", "NOT ([Status]='Refunded' OR [Status]='Paid') OR [ReferenceNumber] IS NOT NULL");
                t.HasCheckConstraint("CK_payments_Status", "[Status]='Cancelled' OR [Status]='Refunded' OR [Status]='Failed' OR [Status]='Paid' OR [Status]='Pending'");
                t.HasCheckConstraint("CK_payments_Target", "[PaymentType]='Order' AND [OrderID] IS NOT NULL AND [ListingID] IS NULL OR [PaymentType]='Featured fee' AND [ListingID] IS NOT NULL AND [OrderID] IS NULL AND [Amount]=(15.00) AND [PaymentMethod]<>'Cash on delivery'");
                t.HasCheckConstraint("CK_payments_Type", "[PaymentType]='Featured fee' OR [PaymentType]='Order'");
            });
            e.HasKey(x => x.PaymentID).HasName("PK_payments");
             
            e.HasIndex(x => x.ListingID).HasDatabaseName("IX_payments_Listing").HasFilter("[ListingID] IS NOT NULL");
            e.HasIndex(x => x.OrderID).IsUnique().HasDatabaseName("UX_payments_Order").HasFilter("[OrderID] IS NOT NULL");
            e.HasIndex(x => x.ReferenceNumber).IsUnique().HasDatabaseName("UX_payments_Reference").HasFilter("[ReferenceNumber] IS NOT NULL");
            e.Property(x => x.PaymentType).HasMaxLength(15).IsUnicode(false);
            e.Property(x => x.PaymentMethod).HasMaxLength(20).IsUnicode(false);
            e.Property(x => x.Amount).HasColumnType("decimal(10,2)");
            e.Property(x => x.ReferenceNumber).HasMaxLength(30).IsUnicode(false);
            e.Property(x => x.PaymentDate).HasColumnType("datetime2").HasDefaultValueSql("sysdatetime()");
            e.Property(x => x.Status).HasMaxLength(10).IsUnicode(false).HasDefaultValue("Pending");
        });

         
        b.Entity<ReturnRequest>(e =>
        {
            e.ToTable("return_requests", t =>
            {
                t.HasCheckConstraint("CK_returns_Decision", "[Status]='Pending' AND [AdminID] IS NULL AND [RefundAmount] IS NULL OR [Status]='Approved' AND [AdminID] IS NOT NULL AND [RefundAmount]>(0) OR [Status]='Rejected' AND [AdminID] IS NOT NULL AND [RefundAmount] IS NULL");
                t.HasCheckConstraint("CK_returns_Status", "[Status]='Rejected' OR [Status]='Approved' OR [Status]='Pending'");
            });
            e.HasKey(x => x.ReturnID).HasName("PK_return_requests");
            e.HasIndex(x => x.OrderID).IsUnique().HasDatabaseName("UQ_return_requests_Order");
            e.Property(x => x.Reason).HasMaxLength(500).IsUnicode(true);
            e.Property(x => x.EvidenceImage).HasMaxLength(500).IsUnicode(true);
            e.Property(x => x.RefundAmount).HasColumnType("decimal(10,2)");
            e.Property(x => x.RequestDate).HasColumnType("datetime2").HasDefaultValueSql("sysdatetime()");
            e.Property(x => x.Status).HasMaxLength(10).IsUnicode(false).HasDefaultValue("Pending");
            e.HasOne(x => x.Admin).WithMany().HasForeignKey(x => x.AdminID).HasConstraintName("FK_returns_admins").OnDelete(DeleteBehavior.NoAction);
        });

         
        b.Entity<Review>(e =>
        {
            e.ToTable("reviews", t => t.HasCheckConstraint("CK_reviews_Rating", "[Rating]>=(1) AND [Rating]<=(5)"));
            e.HasKey(x => x.ReviewID).HasName("PK_reviews");
            e.HasIndex(x => x.OrderID).IsUnique().HasDatabaseName("UQ_reviews_Order");
            e.Property(x => x.Comment).HasMaxLength(500).IsUnicode(true);
            e.Property(x => x.ReviewDate).HasColumnType("datetime2").HasDefaultValueSql("sysdatetime()");
        });

         
        b.Entity<FailedJob>(e =>
        {
            e.HasKey(x => x.Id).HasName("PK_failed_jobs");
            e.HasIndex(x => x.Uuid).IsUnique().HasDatabaseName("failed_jobs_uuid_unique");
            e.Property(x => x.FailedAt).HasColumnType("datetime").HasDefaultValueSql("getdate()");
        });
    }
}
