--==1. EXISTS clause==--
SELECT cEmail, cPhoneNumber
FROM Customer
WHERE EXISTS(SELECT OrderID FROM Orders WHERE Orders.CustomerID = Customer.CustomerID AND Status = 'Pending');

--==2. IIF Function==--
SELECT CustomerID, IIF(PointBalance > 100, 'Discount', 'No Discount')
FROM Membership;

--==3. CASE Statement==--

SELECT CustomerID, MembershipType,
	CASE
		WHEN MembershipType = 'Gold' THEN 'Top Tier Member'
		WHEN MembershipType = 'Silver' THEN 'Mid Tier Member'
		WHEN MembershipType = 'Bronze' THEN 'Basic Tier Member'
		ELSE 'No Membership'
	END AS MembershipLevel
FROM Membership;

--==4. Aggregation with ROLLUP==--
SELECT CustomerID,
SUM(TotalAmount) AS TotalSpent
FROM Orders
GROUP BY ROLLUP (CustomerID);

--==5 Aggregation with CUBE==--
SELECT 
    Status,
    CustomerID,
    SUM(totalAmount) AS TotalSales
FROM Orders
GROUP BY CUBE (Status, CustomerID)
ORDER BY Status, CustomerID;

--==6.  Creation and use of Index==--

--==6a Creating a non-clustered index on Email in the Customer table==--
CREATE NONCLUSTERED INDEX IDX_Customer_Email
ON Customer(cEmail);

--==6b viewing Indexes on Customer table==--
SELECT name AS IndexName, type_desc AS IndexType
FROM sys.indexes
WHERE object_id = OBJECT_ID('Customer');

--==7.0a VIEWING EXECUTION PLANS FOR QUERIES==--
--ACTUAL EXECUTION PLAN - seeing real time statistics
--shows all order and inventory information for 'Spider-Man #1'
SELECT *
FROM OrderItem oi
JOIN InventoryItem ii ON oi.InventoryItemID = ii.InventoryItemID
JOIN Product p ON ii.ProductID = p.ProductID
WHERE p.ProductName = 'Spider-Man #1'

--==7.0b VIEWING EXECUTION PLANS FOR QUERIES==--
--Joining Customer and Order, adds total orders and spending for each customer
--orders in descending order by TotalSpent
SELECT
	c.CustomerID,
	c.cFirstName,
	c.cLastName,
	COUNT(o.OrderID) AS TotalOrders,
	SUM(o.totalAmount) AS TotalSpent
FROM Customer c
JOIN Orders o ON c.CustomerID = o.CustomerID
GROUP BY c.CustomerID, c.cFirstName, c.cLastName
ORDER BY TotalSpent DESC;

--==8.0 ROW_NUMBER FUNCTION==--
--Selects OrderID, cFirstName, cLastName, OrderDate, and totalAmount and creates a new row
--in sequential order listed in order of OrderDate
SELECT
	o.OrderID,
	c.cFirstName,
	c.cLastName,
	o.OrderDate,
	o.totalAmount,
	ROW_NUMBER() OVER (ORDER BY o.OrderDate) AS RowNum
FROM Orders o
JOIN Customer c ON o.CustomerID = c.CustomerID
ORDER BY o.OrderDate;

--==9.0 RANK() FUNCTION==--
--Selecting OrderID, cFirstName, cLastName and totalAmount and joining Orders and Customers table
--RANK() assigns a rank to each totalAmount value (skips duplicates) and is being listed in descending order
SELECT
	o.OrderID,
	c.cFirstName,
	c.cLastName,
	o.totalAmount,
	RANK() OVER (ORDER BY o.totalAmount DESC) AS OrderRank
FROM Orders o
JOIN Customer c ON o.CustomerID = c.CustomerID
ORDER BY OrderRank;