CREATE DATABASE IF NOT EXISTS week7_norm;
USE week7_norm;

-- ==========================================
-- Question 1: Achieving First Normal Form (1NF)
-- ==========================================
-- Violates 1NF because ProductDetail.Products contains multiple values in a single cell
-- (e.g., 'Laptop, Mouse'). Normalizing to 1NF stores one product per row.

CREATE TABLE ProductDetail_1NF (
    OrderID INT NOT NULL,
    CustomerName VARCHAR(100) NOT NULL,
    Product VARCHAR(100) NOT NULL,
    PRIMARY KEY (OrderID, Product)
);

INSERT INTO ProductDetail_1NF (OrderID, CustomerName, Product) VALUES
    (101, 'John Doe', 'Laptop'),
    (101, 'John Doe', 'Mouse'),
    (102, 'Jane Smith', 'Tablet'),
    (102, 'Jane Smith', 'Keyboard'),
    (102, 'Jane Smith', 'Mouse'),
    (103, 'Emily Clark', 'Phone');

SELECT OrderID, CustomerName, Product
FROM ProductDetail_1NF;


-- ==========================================
-- Question 2: Achieving Second Normal Form (2NF)
-- ==========================================
-- Partial Dependency:
-- With composite primary key (OrderID, Product), CustomerName depends only on OrderID
-- rather than the entire composite key (OrderID, Product).
-- Split into Orders (order/customer info) and OrderItems (products and quantities).

CREATE TABLE Orders (
    OrderID INT PRIMARY KEY,
    CustomerName VARCHAR(100) NOT NULL
);

CREATE TABLE OrderItems (
    OrderID INT NOT NULL,
    Product VARCHAR(100) NOT NULL,
    Quantity INT NOT NULL CHECK (Quantity > 0),
    PRIMARY KEY (OrderID, Product),
    CONSTRAINT fk_orderitems_orders
        FOREIGN KEY (OrderID) REFERENCES Orders(OrderID)
);

INSERT INTO Orders (OrderID, CustomerName) VALUES
    (101, 'John Doe'),
    (102, 'Jane Smith'),
    (103, 'Emily Clark');

INSERT INTO OrderItems (OrderID, Product, Quantity) VALUES
    (101, 'Laptop', 2),
    (101, 'Mouse', 1),
    (102, 'Tablet', 3),
    (102, 'Keyboard', 1),
    (102, 'Mouse', 2),
    (103, 'Phone', 1);

SELECT OrderID, CustomerName
FROM Orders;

SELECT OrderID, Product, Quantity
FROM OrderItems;