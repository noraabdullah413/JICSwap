/* =====================================================================
   JIC Swap — sample data (02_insert_data.sql)
   Plain INSERT statements for SQL Server. Run after 01_schema.sql:
     sqlcmd -S 127.0.0.1,1433 -U sa -P 1234 -C -b -i 02_insert_data.sql
   "Today" in this data = 2026-10-14. All data is Saudi / JIC based.
   Every password = the project's fixed hash (unchanged):
     $2y$10$J4eyO6nIhvbH0RhH3Qs5WOs1sy3fXsSWH5q64A71RrD7OyaRQ6m4G
   Students 1–5 are the JIC Swap team (MIS 451, section 203):
     Norah Albuainain, Noor Alsayegh, Basma Alharbi, Wadiah Abadi, Maha Alanazi.
   Sign in as the main persona: 431200101@rcjy.edu.sa (buyer of PUR-2026-0912,
   seller of LST-2026-0447 with the incoming request PUR-2026-0921).
   Admins: a.alotaibi@rcjy.edu.sa · k.alharthi@rcjy.edu.sa

   Listing photos, proof-of-experience and evidence images are real photos from
   Wikimedia Commons (free licences; credit = the file page):
     https://commons.wikimedia.org/wiki/File:(Indonesia)_Buku_SMA_Kelas_10_-_Kurikulum_Merdeka.jpg
     https://commons.wikimedia.org/wiki/File:2023_Okulary_ochronne_(1).jpg
     https://commons.wikimedia.org/wiki/File:A_textbook_on_mechanical_and_electrical_engineering_(1902)_(14585484059).jpg
     https://commons.wikimedia.org/wiki/File:Anker_compass_set_in_case.jpg
     https://commons.wikimedia.org/wiki/File:AutoCAD_drawing_of_a_Great_Western_King.jpg
     https://commons.wikimedia.org/wiki/File:AutoCad_Architectural_drawing.png
     https://commons.wikimedia.org/wiki/File:Casio_FX-82MS_2.jpg
     https://commons.wikimedia.org/wiki/File:Casio_fx-82MS.jpg
     https://commons.wikimedia.org/wiki/File:Casio_fx-991DE_X.JPG
     https://commons.wikimedia.org/wiki/File:Chemistry_Homework_(86548415).jpg
     https://commons.wikimedia.org/wiki/File:Compass,_drawing_(set)_(AM_1937.17-7).jpg
     https://commons.wikimedia.org/wiki/File:Dell_Latitude_E6540.jpg
     https://commons.wikimedia.org/wiki/File:Dell_Latitude_laptops_(1).jpg
     https://commons.wikimedia.org/wiki/File:Empiral_Vision_Grey_goggles.jpg
     https://commons.wikimedia.org/wiki/File:Engineering_Drawing_(book).png
     https://commons.wikimedia.org/wiki/File:Excel_chart.PNG
     https://commons.wikimedia.org/wiki/File:Fx-991EX.jpg
     https://commons.wikimedia.org/wiki/File:GD09_Poster_Session.jpg
     https://commons.wikimedia.org/wiki/File:Haier_Mini_Refridgerator.JPG
     https://commons.wikimedia.org/wiki/File:Heinkel_He_219_AutoCAD_els%C5%91.png
     https://commons.wikimedia.org/wiki/File:Inside_Haier_Mini_Refridgerator_(Full).JPG
     https://commons.wikimedia.org/wiki/File:Jubilee_Campus_MMB_%C2%AB29_Melton_Hall.jpg
     https://commons.wikimedia.org/wiki/File:Jubilee_Campus_MMB_%C2%AB35_Melton_Hall.jpg
     https://commons.wikimedia.org/wiki/File:Lab-notebook-spreadsheet-simulation.jpg
     https://commons.wikimedia.org/wiki/File:Lab_coat_and_scrubs.jpg
     https://commons.wikimedia.org/wiki/File:Laboratory_Coat.jpg
     https://commons.wikimedia.org/wiki/File:Mathematics_(cryptography)_on_a_blackboard.jpg
     https://commons.wikimedia.org/wiki/File:Natalia_Krizhanovskaya_writes_mathematical_formulas_on_the_blackboard_2021.jpg
     https://commons.wikimedia.org/wiki/File:OnlyOffice_spreadsheet_editor.png
     https://commons.wikimedia.org/wiki/File:Organic_Chemistry_is_Voodoo_Witchcraft_(2218133310).jpg
     https://commons.wikimedia.org/wiki/File:Poster_Cient%C3%ADfico.jpg
     https://commons.wikimedia.org/wiki/File:Safety_Goggles.jpg
     https://commons.wikimedia.org/wiki/File:Stack_of_multicolored_books_on_a_table.jpg
     https://commons.wikimedia.org/wiki/File:Stack_of_school_books_on_top_of_a_table.jpg
     https://commons.wikimedia.org/wiki/File:Textbooks_on_desk.jpg
     https://commons.wikimedia.org/wiki/File:Tutoring_Chemistry.jpg
     https://commons.wikimedia.org/wiki/File:Week_9_Fermat_and_Adequality_Proto-Calculus_Notes_-_Part_1.jpg
   ===================================================================== */
SET ANSI_NULLS ON;
SET QUOTED_IDENTIFIER ON;
SET NOCOUNT ON;
GO
USE jicswap_db;
GO

/* admins (2 rows) */
SET IDENTITY_INSERT dbo.admins ON;
INSERT INTO dbo.admins (AdminID, FullName, Email, Password, PhoneNumber) VALUES
(1, N'Amal Al Otaibi', N'a.alotaibi@rcjy.edu.sa', N'$2y$10$J4eyO6nIhvbH0RhH3Qs5WOs1sy3fXsSWH5q64A71RrD7OyaRQ6m4G', N'966553012874'),
(2, N'Khulood Al Harthi', N'k.alharthi@rcjy.edu.sa', N'$2y$10$J4eyO6nIhvbH0RhH3Qs5WOs1sy3fXsSWH5q64A71RrD7OyaRQ6m4G', N'966564120395');
SET IDENTITY_INSERT dbo.admins OFF;
GO

/* students (12 rows) — ProfileImage NULL = the initials avatar of the prototypes */
SET IDENTITY_INSERT dbo.students ON;
INSERT INTO dbo.students (StudentID, FirstName, LastName, Username, Email, Password, PhoneNumber, Major, ProfileImage, AccountStatus, JoinDate) VALUES
(1, N'Norah', N'Albuainain', N'norah.b', N'431200101@rcjy.edu.sa', N'$2y$10$J4eyO6nIhvbH0RhH3Qs5WOs1sy3fXsSWH5q64A71RrD7OyaRQ6m4G', N'966551240071', N'Management Information Systems', NULL, N'Active', '2026-08-30 00:00:00'),
(2, N'Noor', N'Alsayegh', N'noor.s', N'431200102@rcjy.edu.sa', N'$2y$10$J4eyO6nIhvbH0RhH3Qs5WOs1sy3fXsSWH5q64A71RrD7OyaRQ6m4G', N'966562180080', N'Chemical Engineering Technology', NULL, N'Active', '2026-08-31 00:00:00'),
(3, N'Basma', N'Alharbi', N'basma.h', N'431200103@rcjy.edu.sa', N'$2y$10$J4eyO6nIhvbH0RhH3Qs5WOs1sy3fXsSWH5q64A71RrD7OyaRQ6m4G', N'966503310135', N'Mechanical Engineering Technology', NULL, N'Active', '2026-08-27 00:00:00'),
(4, N'Wadiah', N'Abadi', N'wadiah.a', N'431200104@rcjy.edu.sa', N'$2y$10$J4eyO6nIhvbH0RhH3Qs5WOs1sy3fXsSWH5q64A71RrD7OyaRQ6m4G', N'966534420042', N'Business Administration — Marketing', NULL, N'Active', '2026-09-01 00:00:00'),
(5, N'Maha', N'Alanazi', N'maha.e', N'431200105@rcjy.edu.sa', N'$2y$10$J4eyO6nIhvbH0RhH3Qs5WOs1sy3fXsSWH5q64A71RrD7OyaRQ6m4G', N'966545510241', N'Electrical Engineering Technology', NULL, N'Active', '2026-09-01 00:00:00'),
(6, N'Noura', N'Al Shammari', N'noura.sh', N'431200106@rcjy.edu.sa', N'$2y$10$J4eyO6nIhvbH0RhH3Qs5WOs1sy3fXsSWH5q64A71RrD7OyaRQ6m4G', N'966558841276', N'Industrial Chemistry Technology', NULL, N'Active', '2026-08-29 00:00:00'),
(7, N'Sara', N'Al Qahtani', N'sara.q', N'431200107@rcjy.edu.sa', N'$2y$10$J4eyO6nIhvbH0RhH3Qs5WOs1sy3fXsSWH5q64A71RrD7OyaRQ6m4G', N'966569930418', N'Instrumentation and Control Engineering Technology', NULL, N'Active', '2026-08-26 00:00:00'),
(8, N'Layla', N'Al Ahmadi', N'layla.a', N'431200108@rcjy.edu.sa', N'$2y$10$J4eyO6nIhvbH0RhH3Qs5WOs1sy3fXsSWH5q64A71RrD7OyaRQ6m4G', N'966507784512', N'Mechanical Engineering Technology', NULL, N'Active', '2026-09-03 00:00:00'),
(9, N'Reem', N'Al Dossary', N'reem.d', N'431200109@rcjy.edu.sa', N'$2y$10$J4eyO6nIhvbH0RhH3Qs5WOs1sy3fXsSWH5q64A71RrD7OyaRQ6m4G', N'966538826703', N'Business Administration — Accounting', NULL, N'Active', '2026-09-05 00:00:00'),
(10, N'Lama', N'Al Ghamdi', N'lama.g', N'431200110@rcjy.edu.sa', N'$2y$10$J4eyO6nIhvbH0RhH3Qs5WOs1sy3fXsSWH5q64A71RrD7OyaRQ6m4G', N'966541172938', N'Business Administration — Human Resources', NULL, N'Active', '2026-08-28 00:00:00'),
(11, N'Hessa', N'Al Mutairi', N'hessa.m', N'431200111@rcjy.edu.sa', N'$2y$10$J4eyO6nIhvbH0RhH3Qs5WOs1sy3fXsSWH5q64A71RrD7OyaRQ6m4G', N'966590063321', N'Chemical Engineering Technology', NULL, N'Active', '2026-09-08 00:00:00'),
(12, N'Joud', N'Al Zahrani', N'joud.z', N'431200112@rcjy.edu.sa', N'$2y$10$J4eyO6nIhvbH0RhH3Qs5WOs1sy3fXsSWH5q64A71RrD7OyaRQ6m4G', N'966576614409', N'Business Administration — Marketing', NULL, N'Blocked', '2026-09-04 00:00:00');
SET IDENTITY_INSERT dbo.students OFF;
GO

/* categories (8 rows) */
SET IDENTITY_INSERT dbo.categories ON;
INSERT INTO dbo.categories (CategoryID, AdminID, CategoryName, Description, CategoryType) VALUES
(1, 1, N'Textbooks', N'Course books, lab manuals and reference books used at JIC.', N'Item'),
(2, 1, N'Electronics', N'Calculators, laptops, tablets and small appliances for the dorm.', N'Item'),
(3, 1, N'Furniture', N'Desks, chairs and storage for student rooms.', N'Item'),
(4, 2, N'Lab equipment', N'Lab coats, safety goggles and other approved lab gear.', N'Item'),
(5, 2, N'Stationery', N'Drawing sets, rulers, files and exam supplies.', N'Item'),
(6, 1, N'Tutoring', N'Course tutoring by students who earned a high grade in the course.', N'Service'),
(7, 2, N'Design work', N'Posters, presentations and CV design by students.', N'Service'),
(8, 2, N'Technical help', N'AutoCAD, Excel and other technical assignments help.', N'Service');
SET IDENTITY_INSERT dbo.categories OFF;
GO

/* listings (16 rows) — IDs = the LST-2026-NNNN references of the prototypes; MeetingPoints mask 1 Library, 2 Building 15, 4 Student Services */
SET IDENTITY_INSERT dbo.listings ON;
INSERT INTO dbo.listings (ListingID, SellerID, CategoryID, ListingType, Title, Description, Price, ItemCondition, Availability, Status, IsFeatured, FeaturedUntil, PostedDate, proof_of_experience, PriceUnit, DeliveredAt, MeetingPoints, ViewsCount, ProofVerifiedAt) VALUES
(344, 7, 6, N'Service', N'MATH 201 Tutoring — Exam Preparation', N'Two hour exam preparation sessions for MATH 201: limits, derivatives and their applications. I solve the previous midterms with you and give a short practice sheet after each session.', 60.00, NULL, N'Sunday and Tuesday, 5:00 – 7:00 PM', N'Available', 0, NULL, '2026-08-28 18:20:00', N'https://thumb.wikimedia.org/wikipedia/commons/thumb/6/60/Week_9_Fermat_and_Adequality_Proto-Calculus_Notes_-_Part_1.jpg/960px-Week_9_Fermat_and_Adequality_Proto-Calculus_Notes_-_Part_1.jpg', N'Session', N'Library group study rooms', NULL, 96, '2026-08-29 10:05:00'),
(351, 5, 8, N'Service', N'Excel and Data Analysis Help', N'Help with Excel assignments: formulas, pivot tables, charts and simple dashboards. I explain each step and send the final workbook after the session.', 90.00, NULL, N'Monday and Wednesday, 6:00 – 9:00 PM', N'Available', 0, NULL, '2026-09-02 20:10:00', N'https://upload.wikimedia.org/wikipedia/commons/2/27/Excel_chart.PNG', N'Hour', N'Building 15 computer lab', NULL, 74, '2026-09-03 09:40:00'),
(362, 4, 7, N'Service', N'Poster and Presentation Design', N'Academic posters, PowerPoint presentations and CV designs that follow the JIC colours. Two rounds of changes are included; files are sent through the JIC Swap chat.', 70.00, NULL, N'Saturday to Thursday, after 5:00 PM', N'Available', 0, '2026-09-27 00:00:00', '2026-09-05 16:45:00', N'https://thumb.wikimedia.org/wikipedia/commons/thumb/a/a8/Poster_Cient%C3%ADfico.jpg/960px-Poster_Cient%C3%ADfico.jpg', N'Design', N'Online — files shared in the chat', NULL, 141, '2026-09-06 11:20:00'),
(377, 2, 6, N'Service', N'CHEM 101 Tutoring — Weekly Sessions', N'Weekly 90 minute sessions covering stoichiometry, gas laws, thermochemistry and exam preparation. I solve the previous quizzes with you step by step and give a short practice sheet after every session.', 50.00, NULL, N'Sunday to Wednesday, 4:00 – 8:00 PM', N'Available', 0, NULL, '2026-09-14 19:30:00', N'https://thumb.wikimedia.org/wikipedia/commons/thumb/f/f6/Chemistry_Homework_%2886548415%29.jpg/960px-Chemistry_Homework_%2886548415%29.jpg', N'Session', N'Library group study rooms', NULL, 212, '2026-09-15 10:15:00'),
(379, 8, 5, N'Item', N'Technical Drawing Set — Compass and Rulers', N'Complete drawing set used for one semester of MET 111: compass, divider, two set squares and a 30 cm scale ruler in the original case.', 45.00, N'Like New', NULL, N'Sold', 0, NULL, '2026-09-10 13:05:00', NULL, NULL, NULL, 7, 58, NULL),
(383, 3, 1, N'Item', N'Engineering Mechanics: Statics — 14th Edition', N'Hibbeler, 14th edition, used for ME 211. Some pages have light highlighting in chapters 2 and 3 (shown in the second photo).', 110.00, N'Good', NULL, N'Sold', 0, NULL, '2026-08-29 21:15:00', NULL, NULL, NULL, 1, 47, NULL),
(388, 5, 2, N'Item', N'Dell Latitude 5420 — Core i5, 8 GB RAM', N'Dell Latitude 5420, 11th generation Core i5, 8 GB RAM, 256 GB SSD, Windows 11. Battery holds about 5 hours. Comes with the original charger and a sleeve.', 1250.00, N'Good', NULL, N'Reserved', 0, NULL, '2026-09-21 17:40:00', NULL, NULL, NULL, 3, 305, NULL),
(402, 6, 2, N'Item', N'Casio FX-991EX Scientific Calculator', N'Casio FX-991EX ClassWiz, approved for JIC exams. Works perfectly, small scratch on the cover.', 85.00, N'Good', NULL, N'Sold', 0, NULL, '2026-09-01 12:00:00', NULL, NULL, NULL, 5, 88, NULL),
(409, 1, 2, N'Item', N'Casio FX-82MS Scientific Calculator', N'Casio FX-82MS with the slide cover. New battery fitted in September.', 45.00, N'Good', NULL, N'Inactive', 0, NULL, '2026-09-11 09:25:00', NULL, NULL, NULL, 1, 173, NULL),
(418, 3, 1, N'Item', N'Engineering Economy — 9th Edition, Blank & Tarquin', N'Used for IE 305 last semester. Like new — no writing, no missing pages, the cover has a small crease on the back.', 120.00, N'Like New', NULL, N'Reserved', 0, NULL, '2026-09-28 20:30:00', NULL, NULL, NULL, 1, 164, NULL),
(421, 2, 4, N'Item', N'Lab Coat — Size M, Chemistry Lab', N'White cotton lab coat, size M, bought for CHE 112 and never used because I received one from the department.', 60.00, N'New', NULL, N'Available', 0, NULL, '2026-10-01 15:10:00', NULL, NULL, NULL, 6, 39, NULL),
(431, 7, 4, N'Item', N'Safety Goggles — Anti Fog, Unused', N'Anti fog safety goggles with an adjustable strap, still in the original bag.', 25.00, N'New', NULL, N'Sold', 0, NULL, '2026-10-02 11:35:00', NULL, NULL, NULL, 4, 51, NULL),
(436, 1, 1, N'Item', N'Engineering Drawing Textbook — 3rd Edition', N'Engineering drawing textbook used for MET 111, 3rd edition. Corners are slightly worn, all pages complete.', 95.00, N'Good', NULL, N'Reserved', 0, NULL, '2026-09-24 18:00:00', NULL, NULL, NULL, 2, 64, NULL),
(442, 10, 2, N'Item', N'Mini Fridge — 90 Litres, Dorm Size', N'Compact 90 litre fridge with a small freezer box, quiet and energy saving. Used for one year in the dorm.', 300.00, N'Good', NULL, N'Available', 1, '2026-10-16 00:00:00', '2026-10-08 19:50:00', NULL, NULL, NULL, 4, 97, NULL),
(447, 1, 3, N'Item', N'Study Desk with Drawers — Dorm Size', N'Wooden study desk, 100 x 50 cm, with three drawers and a cable hole. Small scratch on the left side, all drawers slide smoothly.', 250.00, N'Good', NULL, N'Available', 1, '2026-10-20 00:00:00', '2026-10-02 17:41:00', NULL, NULL, NULL, 7, 128, NULL),
(452, 1, 8, N'Service', N'AutoCAD Drawing Help — Assignments and Projects', N'2D and 3D AutoCAD drawings for engineering assignments and projects. I explain every step so you can repeat it yourself, and I send the DWG file plus a PDF export after each session.', 90.00, NULL, N'Sunday, Monday and Wednesday, 6:00 – 9:00 PM', N'Available', 0, NULL, '2026-10-13 21:05:00', N'https://upload.wikimedia.org/wikipedia/commons/8/87/AutoCad_Architectural_drawing.png', N'Hour', N'Library group study rooms', NULL, 0, NULL);
SET IDENTITY_INSERT dbo.listings OFF;
GO

/* images (32 rows) — Wikimedia Commons photos (credits at the top of this file) */
SET IDENTITY_INSERT dbo.images ON;
INSERT INTO dbo.images (ImageID, ListingID, Image) VALUES
(1, 344, N'https://thumb.wikimedia.org/wikipedia/commons/thumb/d/d2/Natalia_Krizhanovskaya_writes_mathematical_formulas_on_the_blackboard_2021.jpg/960px-Natalia_Krizhanovskaya_writes_mathematical_formulas_on_the_blackboard_2021.jpg'),
(2, 344, N'https://thumb.wikimedia.org/wikipedia/commons/thumb/f/fc/Mathematics_%28cryptography%29_on_a_blackboard.jpg/960px-Mathematics_%28cryptography%29_on_a_blackboard.jpg'),
(3, 351, N'https://thumb.wikimedia.org/wikipedia/commons/thumb/e/e5/Lab-notebook-spreadsheet-simulation.jpg/960px-Lab-notebook-spreadsheet-simulation.jpg'),
(4, 351, N'https://thumb.wikimedia.org/wikipedia/commons/thumb/2/2e/OnlyOffice_spreadsheet_editor.png/960px-OnlyOffice_spreadsheet_editor.png'),
(5, 362, N'https://thumb.wikimedia.org/wikipedia/commons/thumb/a/a8/Poster_Cient%C3%ADfico.jpg/960px-Poster_Cient%C3%ADfico.jpg'),
(6, 362, N'https://thumb.wikimedia.org/wikipedia/commons/thumb/7/78/GD09_Poster_Session.jpg/960px-GD09_Poster_Session.jpg'),
(7, 377, N'https://thumb.wikimedia.org/wikipedia/commons/thumb/5/51/Tutoring_Chemistry.jpg/960px-Tutoring_Chemistry.jpg'),
(8, 377, N'https://thumb.wikimedia.org/wikipedia/commons/thumb/f/f6/Chemistry_Homework_%2886548415%29.jpg/960px-Chemistry_Homework_%2886548415%29.jpg'),
(9, 379, N'https://thumb.wikimedia.org/wikipedia/commons/thumb/c/c1/Anker_compass_set_in_case.jpg/960px-Anker_compass_set_in_case.jpg'),
(10, 379, N'https://thumb.wikimedia.org/wikipedia/commons/thumb/8/82/Compass%2C_drawing_%28set%29_%28AM_1937.17-7%29.jpg/960px-Compass%2C_drawing_%28set%29_%28AM_1937.17-7%29.jpg'),
(11, 383, N'https://thumb.wikimedia.org/wikipedia/commons/thumb/e/e6/%28Indonesia%29_Buku_SMA_Kelas_10_-_Kurikulum_Merdeka.jpg/960px-%28Indonesia%29_Buku_SMA_Kelas_10_-_Kurikulum_Merdeka.jpg'),
(12, 383, N'https://thumb.wikimedia.org/wikipedia/commons/thumb/b/b3/Stack_of_school_books_on_top_of_a_table.jpg/960px-Stack_of_school_books_on_top_of_a_table.jpg'),
(13, 388, N'https://thumb.wikimedia.org/wikipedia/commons/thumb/c/ca/Dell_Latitude_E6540.jpg/960px-Dell_Latitude_E6540.jpg'),
(14, 388, N'https://upload.wikimedia.org/wikipedia/commons/f/ff/Dell_Latitude_laptops_%281%29.jpg'),
(15, 402, N'https://upload.wikimedia.org/wikipedia/commons/e/e6/Fx-991EX.jpg'),
(16, 402, N'https://thumb.wikimedia.org/wikipedia/commons/thumb/6/6b/Casio_fx-991DE_X.JPG/960px-Casio_fx-991DE_X.JPG'),
(17, 409, N'https://thumb.wikimedia.org/wikipedia/commons/thumb/e/e8/Casio_fx-82MS.jpg/960px-Casio_fx-82MS.jpg'),
(18, 409, N'https://thumb.wikimedia.org/wikipedia/commons/thumb/1/18/Casio_FX-82MS_2.jpg/960px-Casio_FX-82MS_2.jpg'),
(19, 418, N'https://thumb.wikimedia.org/wikipedia/commons/thumb/2/2b/Stack_of_multicolored_books_on_a_table.jpg/960px-Stack_of_multicolored_books_on_a_table.jpg'),
(20, 418, N'https://thumb.wikimedia.org/wikipedia/commons/thumb/e/ee/Textbooks_on_desk.jpg/960px-Textbooks_on_desk.jpg'),
(21, 421, N'https://thumb.wikimedia.org/wikipedia/commons/thumb/d/d8/Lab_coat_and_scrubs.jpg/960px-Lab_coat_and_scrubs.jpg'),
(22, 421, N'https://upload.wikimedia.org/wikipedia/commons/c/c0/Laboratory_Coat.jpg'),
(23, 431, N'https://thumb.wikimedia.org/wikipedia/commons/thumb/7/79/Empiral_Vision_Grey_goggles.jpg/960px-Empiral_Vision_Grey_goggles.jpg'),
(24, 431, N'https://thumb.wikimedia.org/wikipedia/commons/thumb/f/f0/2023_Okulary_ochronne_%281%29.jpg/960px-2023_Okulary_ochronne_%281%29.jpg'),
(25, 436, N'https://upload.wikimedia.org/wikipedia/commons/1/16/Engineering_Drawing_%28book%29.png'),
(26, 436, N'https://thumb.wikimedia.org/wikipedia/commons/thumb/1/1f/A_textbook_on_mechanical_and_electrical_engineering_%281902%29_%2814585484059%29.jpg/960px-A_textbook_on_mechanical_and_electrical_engineering_%281902%29_%2814585484059%29.jpg'),
(27, 442, N'https://thumb.wikimedia.org/wikipedia/commons/thumb/f/f8/Inside_Haier_Mini_Refridgerator_%28Full%29.JPG/960px-Inside_Haier_Mini_Refridgerator_%28Full%29.JPG'),
(28, 442, N'https://thumb.wikimedia.org/wikipedia/commons/thumb/f/f7/Haier_Mini_Refridgerator.JPG/960px-Haier_Mini_Refridgerator.JPG'),
(29, 447, N'https://thumb.wikimedia.org/wikipedia/commons/thumb/e/e5/Jubilee_Campus_MMB_%C2%AB35_Melton_Hall.jpg/960px-Jubilee_Campus_MMB_%C2%AB35_Melton_Hall.jpg'),
(30, 447, N'https://thumb.wikimedia.org/wikipedia/commons/thumb/f/f4/Jubilee_Campus_MMB_%C2%AB29_Melton_Hall.jpg/960px-Jubilee_Campus_MMB_%C2%AB29_Melton_Hall.jpg'),
(31, 452, N'https://thumb.wikimedia.org/wikipedia/commons/thumb/1/15/AutoCAD_drawing_of_a_Great_Western_King.jpg/960px-AutoCAD_drawing_of_a_Great_Western_King.jpg'),
(32, 452, N'https://upload.wikimedia.org/wikipedia/commons/9/9d/Heinkel_He_219_AutoCAD_els%C5%91.png');
SET IDENTITY_INSERT dbo.images OFF;
GO

/* orders (15 rows) — IDs = the PUR-2026-NNNN references; CommissionFee = 5% */
SET IDENTITY_INSERT dbo.orders ON;
INSERT INTO dbo.orders (OrderID, BuyerID, OrderDate, Amount, CommissionFee, MeetingPoint, Status, CompletedDate, MeetingTime, DeliveredDate) VALUES
(761, 10, '2026-09-03 10:20:00', 110.00, 5.50, N'Library main entrance', N'Completed', '2026-09-06 12:40:00', '2026-09-06 12:00:00', '2026-09-06 12:30:00'),
(790, 1, '2026-09-07 19:05:00', 85.00, 4.25, N'Student Services gate', N'Completed', '2026-09-09 13:20:00', '2026-09-09 13:00:00', '2026-09-09 13:10:00'),
(804, 9, '2026-09-15 20:10:00', 50.00, 2.50, N'Library main entrance', N'Completed', '2026-09-18 09:00:00', '2026-09-17 16:00:00', '2026-09-17 17:30:00'),
(812, 1, '2026-09-15 11:30:00', 45.00, 2.25, N'Building 15 lobby', N'Completed', '2026-09-17 10:25:00', '2026-09-17 10:00:00', '2026-09-17 10:15:00'),
(844, 1, '2026-09-22 18:00:00', 50.00, 2.50, N'Library main entrance', N'Completed', '2026-09-24 18:00:00', '2026-09-24 16:00:00', '2026-09-24 17:35:00'),
(865, 11, '2026-10-10 14:30:00', 95.00, 4.75, N'Building 15 lobby', N'Confirmed', NULL, '2026-10-15 11:00:00', NULL),
(877, 1, '2026-10-08 09:40:00', 25.00, 1.25, N'Student Services gate', N'Completed', '2026-10-11 08:50:00', '2026-10-10 12:00:00', '2026-10-10 12:10:00'),
(894, 10, '2026-09-27 16:00:00', 1250.00, 62.50, N'Library main entrance', N'Cancelled', NULL, '2026-09-29 13:00:00', NULL),
(906, 9, '2026-10-01 11:15:00', 1250.00, 62.50, N'Building 15 lobby', N'Confirmed', NULL, '2026-10-15 12:30:00', NULL),
(912, 1, '2026-10-12 14:18:00', 120.00, 6.00, N'Library main entrance', N'Confirmed', NULL, '2026-10-15 14:00:00', NULL),
(915, 7, '2026-10-05 17:00:00', 90.00, 4.50, N'Building 15 lobby', N'Completed', '2026-10-07 09:00:00', '2026-10-06 18:00:00', '2026-10-06 20:00:00'),
(918, 12, '2026-10-05 10:00:00', 250.00, 12.50, N'Student Services gate', N'Cancelled', NULL, '2026-10-07 12:00:00', NULL),
(920, 11, '2026-10-09 15:00:00', 70.00, 3.50, N'Student Services gate', N'Completed', '2026-10-13 10:00:00', '2026-10-12 13:00:00', '2026-10-12 13:15:00'),
(921, 6, '2026-10-13 09:12:00', 250.00, 12.50, N'Library main entrance', N'Pending', NULL, '2026-10-15 14:00:00', NULL),
(923, 8, '2026-10-13 19:30:00', 50.00, 2.50, N'Library main entrance', N'Pending', NULL, '2026-10-19 16:00:00', NULL);
SET IDENTITY_INSERT dbo.orders OFF;
GO

/* order_items (15 rows) */
SET IDENTITY_INSERT dbo.order_items ON;
INSERT INTO dbo.order_items (OrderItemID, OrderID, ListingID, Price) VALUES
(1, 761, 383, 110.00),
(2, 790, 402, 85.00),
(3, 804, 377, 50.00),
(4, 812, 379, 45.00),
(5, 844, 377, 50.00),
(6, 865, 436, 95.00),
(7, 877, 431, 25.00),
(8, 894, 388, 1250.00),
(9, 906, 388, 1250.00),
(10, 912, 418, 120.00),
(11, 915, 351, 90.00),
(12, 918, 447, 250.00),
(13, 920, 362, 70.00),
(14, 921, 447, 250.00),
(15, 923, 377, 50.00);
SET IDENTITY_INSERT dbo.order_items OFF;
GO

/* payments (19 rows) */
SET IDENTITY_INSERT dbo.payments ON;
INSERT INTO dbo.payments (PaymentID, OrderID, ListingID, PaymentType, PaymentMethod, Amount, ReferenceNumber, PaymentDate, Status) VALUES
(1, 761, NULL, N'Order', N'Cash on delivery', 110.00, N'CASH-PUR-2026-0761', '2026-09-06 12:30:00', N'Paid'),
(2, 790, NULL, N'Order', N'Bank transfer', 85.00, N'MOY-3B9E04C1', '2026-09-07 19:07:00', N'Paid'),
(3, 804, NULL, N'Order', N'Digital wallet', 50.00, N'MOY-5D27A8F0', '2026-09-15 20:11:00', N'Refunded'),
(4, 812, NULL, N'Order', N'Cash on delivery', 45.00, N'CASH-PUR-2026-0812', '2026-09-17 10:15:00', N'Paid'),
(5, NULL, 362, N'Featured fee', N'Apple Pay', 15.00, N'MOY-1E92D4A7', '2026-09-20 10:00:00', N'Paid'),
(6, NULL, 388, N'Featured fee', N'Bank transfer', 15.00, NULL, '2026-09-22 08:30:00', N'Failed'),
(7, 844, NULL, N'Order', N'Digital wallet', 50.00, N'MOY-8C61F2B7', '2026-09-22 18:01:00', N'Paid'),
(8, 894, NULL, N'Order', N'Apple Pay', 1250.00, N'MOY-41E7C2D8', '2026-09-27 16:01:00', N'Refunded'),
(9, 906, NULL, N'Order', N'Bank transfer', 1250.00, N'MOY-9D3A6B10', '2026-10-01 11:17:00', N'Paid'),
(10, 918, NULL, N'Order', N'Cash on delivery', 250.00, NULL, '2026-10-05 10:00:00', N'Cancelled'),
(11, 915, NULL, N'Order', N'Cash on delivery', 90.00, N'CASH-PUR-2026-0915', '2026-10-06 20:00:00', N'Paid'),
(12, 877, NULL, N'Order', N'Digital wallet', 25.00, N'MOY-6F0B3C95', '2026-10-08 09:41:00', N'Paid'),
(13, 920, NULL, N'Order', N'Apple Pay', 70.00, N'MOY-C4E8217A', '2026-10-09 15:01:00', N'Paid'),
(14, NULL, 442, N'Featured fee', N'Digital wallet', 15.00, N'MOY-B7203F5E', '2026-10-09 18:00:00', N'Paid'),
(15, 865, NULL, N'Order', N'Digital wallet', 95.00, N'MOY-2A4D9E63', '2026-10-10 14:31:00', N'Paid'),
(16, 912, NULL, N'Order', N'Apple Pay', 120.00, N'MOY-7F3C21AB', '2026-10-12 14:19:00', N'Paid'),
(17, 921, NULL, N'Order', N'Digital wallet', 250.00, N'MOY-E15B07D4', '2026-10-13 09:13:00', N'Paid'),
(18, NULL, 447, N'Featured fee', N'Apple Pay', 15.00, N'MOY-9A41C7D2', '2026-10-13 17:41:00', N'Paid'),
(19, 923, NULL, N'Order', N'Cash on delivery', 50.00, NULL, '2026-10-13 19:30:00', N'Pending');
SET IDENTITY_INSERT dbo.payments OFF;
GO

/* reviews (6 rows) */
SET IDENTITY_INSERT dbo.reviews ON;
INSERT INTO dbo.reviews (ReviewID, OrderID, Rating, Comment, ReviewDate) VALUES
(1, 761, 4, N'Good price for a used copy. Hand over took two days to arrange because of our class times.', '2026-09-07 08:10:00'),
(2, 790, 5, N'Calculator works perfectly and Noura was on time at the Student Services gate.', '2026-09-09 15:00:00'),
(3, 812, 5, N'Exactly as described, the case is like new.', '2026-09-17 13:40:00'),
(4, 844, 5, N'Very clear explanation of gas laws, I passed the quiz. Recommended.', '2026-09-25 09:05:00'),
(5, 915, 4, N'Helpful session, the pivot tables finally make sense. Started ten minutes late.', '2026-10-07 11:30:00'),
(6, 920, 5, N'Beautiful poster, delivered before the deadline with the changes I asked for.', '2026-10-13 12:15:00');
SET IDENTITY_INSERT dbo.reviews OFF;
GO

/* return_requests (3 rows) */
SET IDENTITY_INSERT dbo.return_requests ON;
INSERT INTO dbo.return_requests (ReturnID, OrderID, AdminID, Reason, EvidenceImage, RefundAmount, RequestDate, Status) VALUES
(1, 761, 2, N'Some pages have highlighting that was not mentioned in the listing.', N'https://thumb.wikimedia.org/wikipedia/commons/thumb/e/ee/Textbooks_on_desk.jpg/960px-Textbooks_on_desk.jpg', NULL, '2026-09-08 09:30:00', N'Rejected'),
(2, 804, 1, N'The tutor did not come to the Library study room; I waited 30 minutes and confirmed the booking by mistake.', N'https://thumb.wikimedia.org/wikipedia/commons/thumb/7/74/Organic_Chemistry_is_Voodoo_Witchcraft_%282218133310%29.jpg/960px-Organic_Chemistry_is_Voodoo_Witchcraft_%282218133310%29.jpg', 50.00, '2026-09-19 08:15:00', N'Approved'),
(3, 877, NULL, N'One lens is scratched although the listing said unused.', N'https://thumb.wikimedia.org/wikipedia/commons/thumb/0/0a/Safety_Goggles.jpg/960px-Safety_Goggles.jpg', NULL, '2026-10-12 10:05:00', N'Pending');
SET IDENTITY_INSERT dbo.return_requests OFF;
GO

/* messages (14 rows) */
SET IDENTITY_INSERT dbo.messages ON;
INSERT INTO dbo.messages (MessageID, SenderID, ReceiverID, ListingID, Content, SentDate, IsRead) VALUES
(1, 1, 3, 418, N'Assalamu alaikum, is the Engineering Economy book still available? I need it for IE 305.', '2026-10-11 20:05:00', 1),
(2, 3, 1, 418, N'Wa alaikum assalam, yes, the book is still available. No writing inside.', '2026-10-11 20:40:00', 1),
(3, 1, 3, 418, N'I sent the purchase request. Can we meet at the Library main entrance on Thursday at 2 PM?', '2026-10-12 14:25:00', 1),
(4, 3, 1, 418, N'Accepted. See you Thursday at 2 PM at the Library main entrance.', '2026-10-12 15:02:00', 0),
(5, 1, 2, 377, N'Is there a free CHEM 101 session this week?', '2026-09-21 21:10:00', 1),
(6, 2, 1, 377, N'Yes, the Sunday 4 PM session is free.', '2026-09-21 21:32:00', 1),
(7, 7, 1, 431, N'See you at the Student Services gate.', '2026-10-09 19:15:00', 1),
(8, 1, 7, 431, N'One lens has a scratch, so I opened a return request.', '2026-10-12 10:10:00', 0),
(9, 6, 1, 447, N'I finish my lab at 12:30, can we meet after that?', '2026-10-13 09:12:00', 0),
(10, 11, 1, 436, N'Hi, I sent a request for the drawing textbook. Is the Building 15 lobby fine?', '2026-10-10 14:32:00', 1),
(11, 1, 11, 436, N'Yes, Thursday 11 AM works for me.', '2026-10-10 15:00:00', 1),
(12, 9, 5, 388, N'Does the laptop come with the charger?', '2026-09-30 22:05:00', 1),
(13, 5, 9, 388, N'Yes, the original charger and a sleeve.', '2026-09-30 22:20:00', 1),
(14, 8, 2, 377, N'I need help with gas laws before the quiz on Monday.', '2026-10-13 19:30:00', 0);
SET IDENTITY_INSERT dbo.messages OFF;
GO

/* favourites (10 rows) */
SET IDENTITY_INSERT dbo.favourites ON;
INSERT INTO dbo.favourites (FavouriteID, StudentID, ListingID, DateAdded) VALUES
(1, 1, 421, '2026-10-03 12:00:00'),
(2, 1, 442, '2026-10-09 21:10:00'),
(3, 1, 344, '2026-09-20 18:30:00'),
(4, 1, 388, '2026-09-22 10:45:00'),
(5, 6, 447, '2026-10-12 22:40:00'),
(6, 6, 421, '2026-10-04 09:20:00'),
(7, 9, 388, '2026-09-25 13:05:00'),
(8, 10, 447, '2026-10-06 16:00:00'),
(9, 11, 362, '2026-10-08 20:15:00'),
(10, 8, 377, '2026-10-12 17:50:00');
SET IDENTITY_INSERT dbo.favourites OFF;
GO

/* complaints (7 rows) */
SET IDENTITY_INSERT dbo.complaints ON;
INSERT INTO dbo.complaints (ComplaintID, ReporterID, StudentID, ListingID, AdminID, ReportType, Reason, Description, ReportDate, Status, ActionTaken) VALUES
(1, 10, 12, NULL, 1, N'User', N'No-show at the meeting point', N'Joud did not come to the Student Services gate twice and did not answer in the chat.', '2026-09-28 13:20:00', N'Resolved', N'Account blocked after two confirmed no-shows.'),
(2, 7, 12, NULL, 1, N'User', N'Rude behaviour', N'The buyer was rude during the hand over and refused to follow the exchange rules.', '2026-09-29 18:05:00', N'Resolved', N'Same case as the previous complaint — account already blocked.'),
(3, 9, 2, 377, 1, N'Service', N'Session started late', N'The session started 20 minutes after the booked time.', '2026-09-19 09:00:00', N'Dismissed', N'The chat shows the tutor agreed the new time with the buyer; no rule was broken.'),
(4, 6, 8, NULL, 2, N'User', N'Inappropriate messages', N'Messages were sent late at night asking to meet outside the approved points.', '2026-09-24 11:40:00', N'Resolved', N'Written warning sent to the student.'),
(5, 1, 7, 431, 2, N'Listing', N'Item not as described', N'The goggles were described as unused but one lens is scratched.', '2026-10-12 10:20:00', N'Under Review', NULL),
(6, 11, 5, 388, NULL, N'Listing', N'Misleading price', N'The listed price is different from the price offered in the chat.', '2026-10-13 16:10:00', N'Pending', NULL),
(7, 4, 3, 418, NULL, N'Listing', N'Duplicate listing', N'The same textbook appears to be posted twice with different photos.', '2026-10-11 12:30:00', N'Pending', NULL);
SET IDENTITY_INSERT dbo.complaints OFF;
GO

/* announcements (8 rows) — IDs = ANN-2026-0NN references (012–014 as on the landing page) */
SET IDENTITY_INSERT dbo.announcements ON;
INSERT INTO dbo.announcements (AnnouncementID, AdminID, Title, Message, PostedDate, Status) VALUES
(7, 1, N'JIC Swap is open for semester 481', N'Students can now register with their college email and post items and services.', '2026-08-17 09:00:00', N'Archived'),
(8, 1, N'Verify your college email to start selling', N'Only verified @rcjy.edu.sa accounts can post listings or send purchase requests.', '2026-08-20 10:30:00', N'Archived'),
(9, 2, N'Proof of experience for tutoring', N'Tutoring services need the grade you earned in the course before they are published.', '2026-08-24 12:00:00', N'Archived'),
(10, 2, N'Apple Pay is now available', N'Purchases and featured listing fees can be paid with Apple Pay through Moyasar.', '2026-08-27 14:15:00', N'Archived'),
(11, 1, N'Report no-shows from the purchase page', N'If the other student does not arrive, submit a complaint from the purchase tracking page.', '2026-08-31 08:45:00', N'Archived'),
(12, 1, N'Approved campus hand over points', N'Campus hand over points limited to the Library entrance, Building 15 lobby and Student Services gate.', '2026-09-03 09:00:00', N'Active'),
(13, 2, N'Featured listing fee', N'Featured listing fee fixed at SAR 15 for a 7 day period.', '2026-09-12 10:00:00', N'Active'),
(14, 1, N'Return and refund window', N'Return and refund window set to 3 days after a purchase is completed.', '2026-09-20 09:30:00', N'Active');
SET IDENTITY_INSERT dbo.announcements OFF;
GO
PRINT 'jicswap_db: sample data inserted.';
GO
