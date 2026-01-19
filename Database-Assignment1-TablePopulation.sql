INSERT INTO Customer(cFirstName, cMiddleName, cLastName, cPhoneNumber, cEmail)
VALUES
('Renato', 'Giuseppe', 'Perocchio', '613-287-8583', 'pero0018@algonquinlive.com'),
('Elissa', 'Henela', 'Perocchio', '613-298-4459', 'bluebell55@gmail.com'),
('Graham', NULL, 'Vandewint', '613-862-6793', 'gvwint@gmail.com'),
('Cloud', NULL, 'Strife', '613-999-9999', 'comicallybigsword@gmail.com'),
('Clark', NULL, 'Kent', '613-447-7765', 'totallynotsuperman@hotmail.com'),
('Bruce', NULL, 'Banner', '613-876-5432', 'imgreen@proton.com'),
('Robert', 'Claudio', 'Perocchio', '613-586-6624', 'rperocchio@rogers.com'),
('Silvana', 'Matilde', 'Busa', '613-195-2195', 'sbusa@gmail.com'),
('Joe', NULL, 'Busa', '613-753-9753', 'namelessone@gmail.com'),
('Talia', NULL, 'Busa', '613-234-6789', 'pinkponies@gmail.com'),
('Nick', 'Captain', 'Fury', '613-555-4455', 'theboss@gmail.com'),
('Thor', NULL, 'Odinson', '613-747-4457', 'almighty@hoymoail.com'),
('Jon', NULL, 'Kent', '613-888-8479', 'superson@gmail.com'),
('Phil', NULL, 'Gravel', '613-286-6577', 'grav0035@algonquinlive.com'),
('Barry', NULL, 'Sanders', '613-215-2025', 'goatrb@gmail.com');

INSERT INTO Series(Title, StartYear, EndYear, Notes)
VALUES
('Spider-Man', 1963, NULL, 'Classic Marvel series'),
('Batman', 1940, NULL, 'DC flagship'),
('Superman', 1939, NULL, 'DC icon'),
('Avengers', 1963, NULL, 'Marvel team-up'),
('X-Men', 1963, NULL, 'Mutant heroes'),
('Iron Man', 1968, NULL, 'Tech hero Tony Stark'),
('Thor', 1966, NULL, 'God of Thunder'),
('Hulk', 1962, NULL, 'The Incredible Hulk'),
('Justice League', 1960, NULL, 'DC superhero team'),
('Daredevil', 1964, NULL, 'Blind vigilante'),
('Teenage Mutant Ninja Turtles', 1984, NULL, 'Classic TMNT comic series');

INSERT INTO Comic(SeriesID, IssueNumber, Title, Publisher, Writer, Artist)
VALUES
(1, 1, 'Spider-Man #1', 'Marvel', 'Stan Lee', 'Steve Ditko'),
(2, 1, 'Batman #1', 'DC', 'Bob Kane', 'Jerry Robinson'),
(3, 1, 'Superman #1', 'DC', 'Jerry Siegel', 'Joe Shuster'),
(4, 5, 'Avengers #5', 'Marvel', 'Stan Lee', 'Jack Kirby'),
(5, 12, 'X-Men #12', 'Marvel', 'Chris Claremont', 'John Byrne'),
(6, 3, 'Iron Man #3', 'Marvel', 'David Michelinie', 'Bob Layton'),
(7, 25, 'Thor #25', 'Marvel', 'Jason Aaron', 'Esad Ribic'),
(8, 14, 'Hulk #14', 'Marvel', 'Peter David', 'Dale Keown'),
(9, 50, 'Justice League #50', 'DC', 'Gardner Fox', 'Mike Sekowsky'),
(10, 8, 'Daredevil #8', 'Marvel', 'Frank Miller', 'Klaus Janson'),
(11, 1, 'TMNT #1', 'Mirage', 'Kevin Eastman', 'Peter Laird'),
(11, 2, 'TMNT #2', 'Mirage', 'Kevin Eastman', 'Peter Laird'),
(11, 3, 'TMNT #3', 'Mirage', 'Kevin Eastman', 'Peter Laird');

INSERT INTO Omnibus(SeriesID, PageNumber, Title, Publisher, Writer, Artist)
VALUES
(1, 500, 'Spider-Man Omnibus Vol. 1', 'Marvel', 'Stan Lee', 'Steve Ditko'),
(2, 600, 'Batman Omnibus Vol. 1', 'DC', 'Frank Miller', 'David Mazzucchelli'),
(4, 550, 'Avengers Omnibus Vol. 1', 'Marvel', 'Roy Thomas', 'John Buscema'),
(5, 520, 'X-Men Omnibus Vol. 1', 'Marvel', 'Chris Claremont', 'John Byrne'),
(9, 580, 'Justice League Omnibus Vol. 1', 'DC', 'Gardner Fox', 'Mike Sekowsky');

INSERT INTO Product(SeriesID, ComicID, OmnibusID, ProductType, ProductName, Description)
VALUES
(1, 1, NULL, 'Comic', 'Spider-Man #1', 'First issue of Spider-Man'),
(2, 2, NULL, 'Comic', 'Batman #1', 'Debut of Batman'),
(3, 3, NULL, 'Comic', 'Superman #1', 'Debut of Superman'),
(4, 4, NULL, 'Comic', 'Avengers #5', 'Team-up issue'),
(5, 5, NULL, 'Comic', 'X-Men #12', 'Classic X-Men'),
(6, 6, NULL, 'Comic', 'Iron Man #3', 'Armor Wars arc'),
(7, 7, NULL, 'Comic', 'Thor #25', 'God of Thunder'),
(8, 8, NULL, 'Comic', 'Hulk #14', 'Smash storyline'),
(9, 9, NULL, 'Comic', 'Justice League #50', 'Team finale'),
(10, 10, NULL, 'Comic', 'Daredevil #8', 'Blind hero arc'),
(1, NULL, 1, 'Omnibus', 'Spider-Man Omnibus', 'Collected Spider-Man issues'),
(2, NULL, 2, 'Omnibus', 'Batman Omnibus', 'Collected Batman issues'),
(4, NULL, 3, 'Omnibus', 'Avengers Omnibus', 'Collected Avengers issues'),
(5, NULL, 4, 'Omnibus', 'X-Men Omnibus', 'Collected X-Men issues'),
(9, NULL, 5, 'Omnibus', 'Justice League Omnibus', 'Collected JL issues'),
(11, 11, NULL, 'Comic', 'TMNT #1', 'First TMNT comic issue'),
(11, 12, NULL, 'Comic', 'TMNT #2', 'Second TMNT comic issue'),
(11, 13, NULL, 'Comic', 'TMNT #3', 'Third TMNT comic issue');

INSERT INTO InventoryItem(ProductID, Stock, SalePrice, [Condition], Notes)
VALUES
(1, 10, 5.99, 'New', 'Mint'),
(2, 8, 6.99, 'New', 'Reprint'),
(3, 5, 7.49, 'Used', 'Good'),
(4, 7, 8.99, 'New', 'Classic'),
(5, 4, 5.49, 'Used', 'Some wear'),
(6, 6, 6.79, 'New', 'Collector'),
(7, 9, 5.59, 'New', 'Limited'),
(8, 3, 4.99, 'Used', 'Minor wear'),
(9, 12, 6.29, 'New', 'Standard'),
(10, 2, 5.39, 'Used', 'Signed'),
(11, 5, 39.99, 'New', 'Hardcover Omnibus'),
(12, 4, 42.99, 'New', 'Deluxe Omnibus'),
(13, 3, 37.99, 'New', 'Collector Omnibus'),
(14, 2, 41.49, 'New', 'Full color'),
(15, 6, 45.99, 'New', 'Special Edition'),
(16, 3, 4.99, 'New', 'TMNT #1 copy'),
(17, 3, 4.99, 'New', 'TMNT #2 copy'),
(18, 3, 4.99, 'New', 'TMNT #3 copy');


INSERT INTO Orders(CustomerID, OrderDate, Status, totalAmount)
VALUES
(1, '2025-01-05', 'Pending', 12.48),
(2, '2025-02-15', 'Delivered', 25.97),
(3, '2025-03-10', 'Processing', 18.75),
(4, '2025-03-22', 'Shipped', 9.99),
(5, '2025-04-05', 'Pending', 7.49),
(6, '2025-04-18', 'Processing', 21.34),
(7, '2025-05-01', 'Shipped', 14.58),
(8, '2025-05-10', 'Pending', 8.75),
(9, '2025-05-22', 'Delivered', 19.62),
(10, '2025-06-03', 'Pending', 12.24),
(11, '2025-06-15', 'Pending', 11.99),
(12, '2025-06-25', 'Delivered', 23.76),
(13, '2025-07-02', 'Pending', 9.49),
(14, '2025-07-12', 'Pending', 15.63),
(15, '2025-07-20', 'Shipped', 5.99),
(1, '2025-08-01', 'Pending', 11.26),
(2, '2025-08-05', 'Shipped', 5.63);

INSERT INTO Payment(OrderID, PaymentDate, Cost, Tax, Discount, PaymentMethod, Status)
VALUES
(1, '2025-01-06', 11.03, 1.45, 0.00, 'Credit', 'Paid'),
(2, '2025-02-16', 22.99, 2.98, 0.00, 'Debit', 'Paid'),
(3, '2025-03-11', 16.55, 2.20, 0.00, 'Credit', 'Paid'),
(4, '2025-03-23', 8.85, 1.14, 0.00, 'Cash', 'Paid'),
(5, '2025-04-06', 6.62, 0.87, 0.00, 'Credit', 'Paid'),
(6, '2025-04-19', 18.87, 2.47, 0.00, 'Credit', 'Paid'),
(7, '2025-05-02', 16.80, 2.18, 4.40, 'Cash', 'Paid'),
(8, '2025-05-11', 7.75, 1.01, 0.00, 'Debit', 'Paid'),
(9, '2025-05-23', 17.36, 2.26, 0.00, 'Credit', 'Paid'),
(10, '2025-06-04', 14.42, 1.82, 4.00, 'Credit', 'Paid'),
(11, '2025-06-16', 10.62, 1.37, 0.00, 'Credit', 'Paid'),
(12, '2025-06-26', 21.05, 2.71, 0.00, 'Cash', 'Paid'),
(13, '2025-07-03', 8.41, 1.08, 0.00, 'Debit', 'Paid'),
(14, '2025-07-13', 19.00, 2.47, 6.84, 'Credit', 'Paid'),
(15, '2025-07-21', 5.30, 0.69, 0.00, 'Debit', 'Paid'),
(16, '2025-08-02', 9.98, 1.28, 0.00, 'Credit', 'Paid'),
(17, '2025-08-06', 4.99, 0.64, 0.00, 'Credit', 'Paid');

INSERT INTO OrderItem(OrderID, InventoryItemID, Quantity, PricePerUnit)  --THIS TABLE IS COMPLETELY BUSTED
VALUES
(1, 1, 2, 5.99),
(2, 2, 3, 6.99),
(3, 3, 1, 7.49),
(4, 4, 1, 8.99),
(5, 5, 1, 5.49),
(6, 6, 2, 6.79),
(7, 7, 3, 5.59),
(8, 8, 1, 4.99),
(9, 9, 3, 6.29),
(10, 10, 2, 5.39),
(11, 11, 1, 39.99),
(12, 12, 1, 42.99),
(13, 13, 1, 37.99),
(14, 14, 1, 41.49),
(15, 15, 1, 45.99);


INSERT INTO Membership(CustomerID, MembershipType, StartDate, EndDate, Status, PointBalance)
VALUES
(1, 'Gold', '2025-01-01', '2026-01-01', 'Active', 250),
(2, 'Silver', '2025-01-10', '2026-01-10', 'Active', 180),
(3, 'Bronze', '2025-02-01', '2026-02-01', 'Active', 90),
(4, 'Gold', '2025-03-01', '2026-03-01', 'Active', 300),
(5, 'Silver', '2025-04-01', '2026-04-01', 'Active', 160),
(6, 'Gold', '2025-04-15', '2026-04-15', 'Active', 220),
(7, 'Bronze', '2025-05-01', '2026-05-01', 'Active', 80),
(8, 'Silver', '2025-05-10', '2026-05-10', 'Active', 150),
(9, 'Gold', '2025-05-20', '2026-05-20', 'Active', 200),
(10, 'Bronze', '2025-06-01', '2026-06-01', 'Active', 75);

INSERT INTO Subscription(CustomerID, SeriesID, StartDate, EndDate, Status)
VALUES
(1, 1, '2025-01-05', '2026-01-05', 'Active'),
(2, 2, '2025-02-15', '2026-02-15', 'Active'),
(3, 3, '2025-03-10', '2026-03-10', 'Active'),
(4, 4, '2025-03-22', '2026-03-22', 'Active'),
(5, 5, '2025-04-05', '2026-04-05', 'Active'),
(6, 6, '2025-04-18', '2026-04-18', 'Active'),
(7, 7, '2025-05-01', '2026-05-01', 'Active'),
(8, 8, '2025-05-10', '2026-05-10', 'Active'),
(9, 9, '2025-05-22', '2026-05-22', 'Active'),
(10, 10, '2025-06-03', '2026-06-03', 'Active'),
(7, 11, '2025-08-01', '2026-08-01', 'Active'),
(8, 11, '2025-08-01', '2026-08-01', 'Active'),
(9, 11, '2025-08-01', '2026-08-01', 'Active'),
(10, 11, '2025-08-01', '2026-08-01', 'Active');