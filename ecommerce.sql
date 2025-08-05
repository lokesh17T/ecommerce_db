-- Step 1: Create the database
create database ecommerce_bds;
USE ecommerce_dbs;

-- Step 2: Users table
CREATE TABLE Users (
  UserID INT NOT NULL AUTO_INCREMENT,
  Name VARCHAR(100),
  Email VARCHAR(100) UNIQUE,
  Password VARCHAR(100),
  Role ENUM('customer', 'admin'),
  PRIMARY KEY (UserID)
);

-- Step 3: Orders table
CREATE TABLE Orders (
  OrderID INT NOT NULL AUTO_INCREMENT,
  UserID INT,
  OrderDate DATETIME,
  Status ENUM('pending', 'shipped', 'Delivered', 'Cancelled'),
  PRIMARY KEY (OrderID),
  FOREIGN KEY (UserID) REFERENCES Users(UserID)
);

-- Step 4: Products table
CREATE TABLE Products (
  ProductID INT NOT NULL AUTO_INCREMENT,
  Name VARCHAR(100),
  Description TEXT,
  Price DECIMAL(10,2),
  Stock INT,
  PRIMARY KEY (ProductID)
);

-- Step 5: OrderItems table
CREATE TABLE OrderItems (
  OrderItemID INT NOT NULL AUTO_INCREMENT,
  OrderID INT,
  ProductID INT,
  Quantity INT,
  PriceAtPurchase DECIMAL(10,2),
  PRIMARY KEY (OrderItemID),
  FOREIGN KEY (OrderID) REFERENCES Orders(OrderID),
  FOREIGN KEY (ProductID) REFERENCES Products(ProductID)
);

-- Step 6: Payments table
CREATE TABLE Payments (
  PaymentID INT NOT NULL AUTO_INCREMENT,
  OrderID INT,
  Amount DECIMAL(10,2),
  PaymentDate DATETIME,
  PaymentMethod VARCHAR(50),
  PRIMARY KEY (PaymentID),
  FOREIGN KEY (OrderID) REFERENCES Orders(OrderID)
);

-- Step 7: Reviews table
CREATE TABLE Review (
  ReviewID INT NOT NULL AUTO_INCREMENT,
  UserID INT,
  ProductID INT,
  Rating INT CHECK (Rating BETWEEN 1 AND 5),
  Comment TEXT,
  ReviewDate DATE,
  PRIMARY KEY (ReviewID),
  FOREIGN KEY (UserID) REFERENCES Users(UserID),
  FOREIGN KEY (ProductID) REFERENCES Products(ProductID)
);

-- Insert into Users
INSERT INTO Users (Name, Email, Password, Role) VALUES
('Lokesh', 'lokesh@example.com', 'lokesh123', 'customer'),
('Ravi', 'ravi@example.com', 'ravi123', 'customer'),
('AdminUser', 'admin@example.com', 'adminpass', 'admin');

-- Insert into Products
INSERT INTO Products (Name, Description, Price, Stock) VALUES
('iPhone 14', 'Latest Apple smartphone', 79999.99, 10),
('Samsung Galaxy S21', 'Flagship Android phone', 64999.00, 15),
('Dell Laptop', 'Powerful business laptop', 55999.50, 8),
('Sony Headphones', 'Noise-cancelling over-ear headphones', 8999.00, 20),
('Realme Watch', 'Smartwatch with fitness tracking', 3999.00, 25);

-- Insert into Orders
INSERT INTO Orders (UserID, OrderDate, Status) VALUES
(1, NOW(), 'pending'),
(2, NOW(), 'shipped'),
(1, NOW(), 'Delivered');

-- Insert into OrderItems
INSERT INTO OrderItems (OrderID, ProductID, Quantity, PriceAtPurchase) VALUES
(1, 1, 1, 79999.99),
(1, 4, 2, 8999.00),
(2, 2, 1, 64999.00),
(3, 3, 1, 55999.50),
(3, 5, 1, 3999.00);

-- Insert into Payments
INSERT INTO Payments (OrderID, Amount, PaymentDate, PaymentMethod) VALUES
(1, 97997.99, NOW(), 'Credit Card'),
(2, 64999.00, NOW(), 'UPI'),
(3, 59998.50, NOW(), 'Net Banking');

-- Insert into Reviews
INSERT INTO Reviews (UserID, ProductID, Rating, Comment, ReviewDate) VALUES
(1, 1, 5, 'Excellent phone!', CURDATE()),
(2, 2, 4, 'Good value for money', CURDATE()),
(1, 4, 3, 'Average sound quality', CURDATE()),
(1, 3, 4, 'Good performance laptop', CURDATE()),
(2, 5, 5, 'Loved the watch!', CURDATE());




-- Get all users who placed orders
SELECT DISTINCT u.Name, u.Email
FROM Users u
JOIN Orders o ON u.UserID = o.UserID;

-- List all products with available stock > 10
SELECT Name, Stock FROM Products WHERE Stock > 10;

-- Total amount paid by each user
SELECT u.Name, SUM(p.Amount) AS TotalSpent
FROM Users u
JOIN Orders o ON u.UserID = o.UserID
JOIN Payments p ON o.OrderID = p.OrderID
GROUP BY u.UserID;

-- Products reviewed with 5-star rating
SELECT p.Name, r.Rating, r.Comment
FROM Products p
JOIN Reviews r ON p.ProductID = r.ProductID
WHERE r.Rating = 5;

-- Total orders and total amount paid for each user
SELECT u.Name, COUNT(o.OrderID) AS TotalOrders, SUM(p.Amount) AS TotalPaid
FROM Users u
JOIN Orders o ON u.UserID = o.UserID
JOIN Payments p ON o.OrderID = p.OrderID
GROUP BY u.UserID;

-- Most sold product
SELECT p.Name, SUM(oi.Quantity) AS TotalSold
FROM Products p
JOIN OrderItems oi ON p.ProductID = oi.ProductID
GROUP BY p.ProductID
ORDER BY TotalSold DESC
LIMIT 1;

-- Find users who haven't placed any orders
SELECT Name FROM Users
WHERE UserID NOT IN (SELECT DISTINCT UserID FROM Orders);
























