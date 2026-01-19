
--FUNCTION TO GATHER CUSTOMERS FULL NAMES
CREATE OR ALTER FUNCTION udf_GetCustomerFirstLastName (@CustomerID INT)
RETURNS VARCHAR(100)
AS
BEGIN
	DECLARE @FullName VARCHAR(100);
	
	SELECT @FullName =
		cFirstName + 
		' ' + cLastName
	FROM Customer
	WHERE CustomerID = @CustomerID;

	RETURN @FullName;
END;
GO

SELECT dbo.udf_GetCustomerFirstLastName(13) AS FullName;
GO

--FUNTION TO GENERATE A CUSTOMERS TOTAL SPEND
CREATE OR ALTER FUNCTION udf_GetTotalSpendbyCustomer (@CustomerID INT)
RETURNS DECIMAL(10,2)
AS
BEGIN
	DECLARE @TotalSpent DECIMAL(10,2);
	
	SELECT @TotalSpent = ISNULL(SUM(Payment.Cost + Payment.Tax - Payment.Discount),0)
	FROM Orders
	JOIN Payment ON Orders.OrderID = Payment.OrderID
	WHERE Orders.CustomerID = @CustomerID;

	RETURN @TotalSpent;
END;
GO

SELECT dbo.udf_GetTotalSpendbyCustomer(2) AS CustomerTotalSpend;
GO

--MERGES THE FIRST 2 FUNCTIONS INTO 1 SELECT TABLE
SELECT
	dbo.udf_GetCustomerFirstLastName (Customer.CustomerID) AS FullName,
	dbo.udf_GetTotalSpendbyCustomer (Customer.CustomerID) AS TotalSpent
FROM Customer;
GO

--FUNCTION TO FIND SPECIFIC INEVNTORY ITEM STOCK
CREATE OR ALTER FUNCTION udf_GetInventoryStock (@ProductID INT)
RETURNS INT
AS
BEGIN
	DECLARE @Stock INT;
	
	SELECT @Stock = Stock
	FROM InventoryItem
	WHERE ProductID = @ProductID;

	RETURN ISNULL(@Stock, 0);
END;
GO

SELECT dbo.udf_GetInventoryStock(3) AS CurrentStock;
GO

--FUNCTION TO FIND ALL PRODUCTS RELATED TO A SERIES TAG
CREATE OR ALTER FUNCTION udf_GetProductsBySeries (@SeriesID INT)
RETURNS TABLE
AS
RETURN
	(
	SELECT
		Product.ProductID,
		Product.ProductType,
		Product.ProductName,
		Product.Description,
		InventoryItem.Stock,
		InventoryItem.SalePrice,
		InventoryItem.[Condition],
		InventoryItem.Notes
	FROM Product
	LEFT JOIN InventoryItem ON Product.ProductID = InventoryItem.ProductID
	WHERE Product.SeriesID = @SeriesID
	);
	GO

SELECT * FROM dbo.udf_GetProductsBySeries(11);
GO

CREATE OR ALTER FUNCTION udf_GetCustomersByMemLevel (@MembershipType VARCHAR(15))
RETURNS TABLE
AS
RETURN
	(
	SELECT
		Customer.CustomerID,
		Customer.cFirstName,
		Customer.cMiddleName,
		Customer.cLastName,
		Customer.cEmail,
		Customer.cPhoneNumber,
		Membership.MembershipType,
		Membership.StartDate,
		Membership.Status,
		Membership.PointBalance
	FROM Customer
	JOIN Membership ON Customer.CustomerID = Membership.CustomerID
	WHERE Membership.MembershipType = @MembershipType
	);
	GO

SELECT * FROM dbo.udf_GetCustomersByMemLevel('Gold');
SELECT * FROM dbo.udf_GetCustomersByMemLevel('Silver');
SELECT * FROM dbo.udf_GetCustomersByMemLevel('Bronze');
GO

--==Part 2: SQL FEATURE 11: STORED PROCEDURES==--

--==STORED PROCEDURE 1==--
--Retrieve all orders made by a customer using their first and last names
CREATE OR ALTER PROCEDURE usp_CustomerOrders
	@CustomerFirstName VARCHAR(15),
	@CustomerLastName VARCHAR(15)
AS
BEGIN
	SELECT 
	c.cFirstName, 
	c.cLastName,
	o.OrderID,
	o.OrderDate, 
	o.Status, 
	o.totalAmount
	FROM Customer AS c
	INNER JOIN Orders AS o 
	ON o.CustomerID = c.CustomerID
	WHERE c.cFirstName = @CustomerFirstName AND c.cLastName = @CustomerLastName
END;

--Execute procedure
EXEC usp_CustomerOrders @CustomerFirstName='Renato', @CustomerLastName='Perocchio';

--==STORED PROCEDURE 2==--
--Insert a new customer into the customer table
CREATE OR ALTER PROCEDURE usp_MakeNewCustomer
	@FirstName VARCHAR(15),
	@MiddleName VARCHAR(15),
	@LastName VARCHAR(15),
	@PhoneNumber VARCHAR(12),
	@Email VARCHAR(45)
AS
BEGIN
	INSERT INTO Customer(cFirstName, cMiddleName, cLastName, cPhoneNumber, cEmail)
	VALUES (@FirstName, @MiddleName, @LastName, @PhoneNumber, @Email)
END;

--Execute Procedure
EXEC usp_MakeNewCustomer @FirstName='Ian', @MiddleName='Ronald', @LastName='Lockyer', 
						 @PhoneNumber='123-456-7890', @Email='lock0170@algonquinlive.com';

--==STORED PROCEDURE 3==--
--Remove a customer from the customer table using customer's first and last name
CREATE OR ALTER PROCEDURE usp_DeleteCustomer
	@FirstName VARCHAR(15),
	@LastName VARCHAR(15)
AS
BEGIN
	DELETE FROM Customer 
	WHERE cFirstName = @FirstName AND cLastName = @LastName
END;

--Execute procedure
EXEC usp_DeleteCustomer @FirstName='Ian', @LastName='Lockyer';

--==STORED PROCEDURE 4==--
--Update the membership status to either active or deactivated based on input using customer's first and last name
CREATE OR ALTER PROCEDURE usp_ChangeMembershipStatus
	@FirstName VARCHAR(15),
	@LastName VARCHAR(15),
	@Status VARCHAR(20)
AS
BEGIN
	UPDATE Membership 
	SET Status = @Status
	WHERE CustomerID = (SELECT CustomerID FROM Customer 
						WHERE cFirstName = @FirstName AND cLastName = @LastName)
	
END;

--Execute Procedure
EXEC usp_ChangeMembershipStatus @FirstName='Cloud', @LastName='Strife', @Status='Deactivated';