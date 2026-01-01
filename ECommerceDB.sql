
CREATE DATABASE IF NOT EXISTS ECommerceDB;
USE ECommerceDB;

--customers table

CREATE TABLE Customers (
    CustomerID INT PRIMARY KEY AUTO_INCREMENT,
    Name VARCHAR(100) NOT NULL,
    Email VARCHAR(100) UNIQUE NOT NULL,
    Phone VARCHAR(15),
    Address VARCHAR(255)
) ENGINE=InnoDB;

--products table

CREATE TABLE Products (
    ProductID INT PRIMARY KEY AUTO_INCREMENT,
    Name VARCHAR(100) NOT NULL,
    Category VARCHAR(50),
    Price DECIMAL(10,2) NOT NULL,
    Stock INT NOT NULL
) ENGINE=InnoDB;

-- Orders Table
CREATE TABLE Orders (
    OrderID INT PRIMARY KEY AUTO_INCREMENT,
    CustomerID INT NOT NULL,
    OrderDate DATETIME DEFAULT CURRENT_TIMESTAMP,
    TotalAmount DECIMAL(10,2) DEFAULT 0,
    FOREIGN KEY (CustomerID) REFERENCES Customers(CustomerID)
        ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE=InnoDB;

-- Order_Items Table
CREATE TABLE Order_Items (
    OrderItemID INT PRIMARY KEY AUTO_INCREMENT,
    OrderID INT NOT NULL,
    ProductID INT NOT NULL,
    Quantity INT NOT NULL,
    Price DECIMAL(10,2) NOT NULL,
    FOREIGN KEY (OrderID) REFERENCES Orders(OrderID)
        ON DELETE CASCADE ON UPDATE CASCADE,
    FOREIGN KEY (ProductID) REFERENCES Products(ProductID)
        ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE=InnoDB;

-- Payments Table
CREATE TABLE Payments (
    PaymentID INT PRIMARY KEY AUTO_INCREMENT,
    OrderID INT NOT NULL,
    PaymentDate DATETIME DEFAULT CURRENT_TIMESTAMP,
    Amount DECIMAL(10,2) NOT NULL,
    PaymentMode ENUM('Credit Card','Debit Card','UPI','Cash') DEFAULT 'Cash',
    FOREIGN KEY (OrderID) REFERENCES Orders(OrderID)
        ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE=InnoDB;

-- Customers
INSERT INTO Customers (Name, Email, Phone, Address)
VALUES
('Swetha','swetha@gmail.com','9876543210','Main St'),
('Priya','priya@gmail.com','9876501234','st peters st'),
('Chandu','chandu@gmail.com','9876509876','Lake Rd');

-- Products
INSERT INTO Products (Name, Category, Price, Stock)
VALUES
('iPhone 14','Electronics',80000,50),
('Samsung Galaxy S23','Electronics',60000,40),
('Nike Shoes','Footwear',5000,100),
('Adidas T-Shirt','Apparel',1200,200);

-- Orders
INSERT INTO Orders (CustomerID) VALUES (1), (2);

-- Order Items
INSERT INTO Order_Items (OrderID, ProductID, Quantity, Price)
VALUES
(1,1,1,80000),
(1,4,2,1200),
(2,2,1,60000),
(2,3,2,5000);

-- Update TotalAmount in Orders
UPDATE Orders o
SET o.TotalAmount = (
    SELECT SUM(oi.Quantity*oi.Price)
    FROM Order_Items oi
    WHERE oi.OrderID = o.OrderID
);

-- Payments
INSERT INTO Payments (OrderID, Amount, PaymentMode)
VALUES
(1,82400,'Credit Card'),
(2,70000,'UPI');

SELECT p.Name, SUM(oi.Quantity) AS TotalSold
FROM Order_Items oi
JOIN Products p ON oi.ProductID = p.ProductID
GROUP BY p.Name
ORDER BY TotalSold DESC;

SELECT c.Name, SUM(o.TotalAmount) AS TotalSpent
FROM Orders o
JOIN Customers c ON o.CustomerID = c.CustomerID
GROUP BY c.Name
ORDER BY TotalSpent DESC;

SELECT DATE(OrderDate) AS OrderDate, SUM(TotalAmount) AS Revenue
FROM Orders
GROUP BY DATE(OrderDate)
ORDER BY OrderDate;

SELECT Name, Stock 
FROM Products
WHERE Stock < 20;