DROP TABLE IF EXISTS Orders;
DROP TABLE IF EXISTS Customer;
DROP TABLE IF EXISTS Payment;
DROP TABLE IF EXISTS InventoryItem;
DROP TABLE IF EXISTS OrderItem;
DROP TABLE IF EXISTS Membership;
DROP TABLE IF EXISTS Subscription;
DROP TABLE IF EXISTS Product;
DROP TABLE IF EXISTS Comic;
DROP TABLE IF EXISTS Omnibus;
DROP TABLE IF EXISTS Series;

CREATE TABLE Customer(
	CustomerID INT IDENTITY(1,1) PRIMARY KEY,
	cFirstName VARCHAR(15) NOT NULL,
	cMiddleName VARCHAR(15),
	cLastName VARCHAR(15) NOT NULL,
	cPhoneNumber VARCHAR(12),
	cEmail VARCHAR(45));
		
CREATE TABLE Orders(
	OrderID INT IDENTITY(1,1) PRIMARY KEY,
	CustomerID INT NOT NULL,
		FOREIGN KEY(CustomerID) REFERENCES Customer(CustomerID),
	OrderDate DATETIME NOT NULL,
	Status VARCHAR(20) NOT NULL,							-- Could be SMALLINT but for simplicity...
	totalAmount DECIMAL(5,2) NOT NULL);

CREATE TABLE Payment(
	PaymentID INT IDENTITY(1,1) PRIMARY KEY,
	OrderID INT NOT NULL,
		FOREIGN KEY(OrderID) REFERENCES Orders(OrderID),
	--Customer.CustomerID INT NOT NULL,
		--FOREIGN KEY(CustomerID) REFERENCES Customer(CustomerID),
	PaymentDate DATETIME NOT NULL,
	Cost DECIMAL(10,2) NOT NULL,
	Tax DECIMAL(10,2) NOT NULL,
	Discount DECIMAL(10,2) NOT NULL,
	PaymentMethod VARCHAR(15) NOT NULL,				-- Could be SMALLINT but for simplicity...
	Status VARCHAR(15));							-- Could be SMALLINT but for simplicity...

CREATE TABLE Series(
	SeriesID INT IDENTITY(1,1) PRIMARY KEY,
	Title VARCHAR(75) NOT NULL,
	StartYear INT NOT NULL,			--In the place of YEAR function because that doesn't exists
	EndYear INT,					--In the place of YEAR function because that doesn't exists
	Notes TEXT);					-- OPTIONAL

CREATE TABLE Comic(
	ComicID INT IDENTITY(1,1) PRIMARY KEY,
	SeriesID INT NOT NULL,
		FOREIGN KEY(SeriesID) REFERENCES Series(SeriesID),
	IssueNumber INT NOT NULL,
	Title VARCHAR(50) NOT NULL,
 -- CoverName VARCHAR(50) NOT NULL
	Publisher VARCHAR(15) NOT NULL,
	Writer VARCHAR(75) NOT NULL,
	Artist VARCHAR(75) NOT NULL);

CREATE TABLE Omnibus(
	OmnibusID INT IDENTITY(1,1) PRIMARY KEY,
	SeriesID INT NOT NULL,
		FOREIGN KEY(SeriesID) REFERENCES Series(SeriesID),
	PageNumber INT NOT NULL,
	Title VARCHAR(50) NOT NULL,
	Publisher VARCHAR(15) NOT NULL,
	Writer VARCHAR(75) NOT NULL,
	Artist VARCHAR(75) NOT NULL);

CREATE TABLE Product(
	ProductID INT IDENTITY(1,1) PRIMARY KEY,		-- Could be SMALLINT but for simplicity...
	SeriesID INT NOT NULL,
		FOREIGN KEY(SeriesID) REFERENCES Series(SeriesID),
	ComicID INT,			--NULL because a products can be from 1 OR many types
		FOREIGN KEY(ComicID) REFERENCES Comic(ComicID),
	OmnibusID INT,			--NULL because a products can be from 1 OR many types
		FOREIGN KEY(OmnibusID) REFERENCES Omnibus(OmnibusID),
	ProductType VARCHAR(20) NOT NULL,				
	ProductName VARCHAR(50) NOT NULL,
	Description TEXT);

CREATE TABLE InventoryItem(
	InventoryItemID INT IDENTITY(1,1) PRIMARY KEY,
	ProductID INT NOT NULL,
		FOREIGN KEY(ProductID) REFERENCES Product(ProductID),
	Stock INT NOT NULL,
	SalePrice DECIMAL(5,2) NOT NULL,
	Condition VARCHAR(15) NOT NULL,					-- Could be SMALLINT but for simplicity...
	Notes TEXT);

CREATE TABLE OrderItem(
	OrderItemID INT IDENTITY(1,1) PRIMARY KEY,
	OrderID INT NOT NULL,
		FOREIGN KEY(OrderID) REFERENCES Orders(OrderID),
	InventoryItemID INT NOT NULL,
		FOREIGN KEY(InventoryItemID) REFERENCES InventoryItem(InventoryItemID),
	Quantity DECIMAL(5,2) NOT NULL,
	PricePerUnit DECIMAL(5,2) NOT NULL);

CREATE TABLE Membership(
	MembershipID INT IDENTITY(1,1) PRIMARY KEY,
	CustomerID INT NOT NULL,
		FOREIGN KEY(CustomerID) REFERENCES Customer(CustomerID),
	MembershipType VARCHAR(15) NOT NULL,
	StartDate DATE,
	EndDate DATE,
	Status VARCHAR(20) NOT NULL,					-- Could be SMALLINT but for simplicity...
	PointBalance INT);								-- Completely Optional

CREATE TABLE Subscription(
	SubscriptionID INT IDENTITY(1,1) PRIMARY KEY,
	CustomerID INT NOT NULL,
		FOREIGN KEY(CustomerID) REFERENCES Customer(CustomerID),
	SeriesID INT NOT NULL,
		FOREIGN KEY(SeriesID) REFERENCES Series(SeriesID),
	StartDate DATETIME NOT NULL,
	EndDate DATETIME NOT NULL,
	Status VARCHAR(20) NOT NULL);					-- Could be SMALLINT but for simplicity...


--NOTES--
--1) Create a Schema and recreate the tables under the schema name
--FIRST:		CREATE SCHEMA [SchemaName]
--SECOND:		CREATE TABLE SchemaName.TableName (...)