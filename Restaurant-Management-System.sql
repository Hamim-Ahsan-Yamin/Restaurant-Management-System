-- =====================================
-- RESTAURANT MANAGEMENT SYSTEM
-- DBMS PROJECT
-- Database: MySQL 8.0
-- =====================================


-- STEP 1: Create and select the database
CREATE DATABASE RestaurantDB;
USE RestaurantDB;


-- STEP 2: Create the tables

-- 1. Customers table
CREATE TABLE Customers (
    customer_id INT PRIMARY KEY,
    customer_name VARCHAR(50),
    phone VARCHAR(20),
    email VARCHAR(50)
);

-- 2. Categories table
CREATE TABLE Categories (
    category_id INT PRIMARY KEY,
    category_name VARCHAR(50)
);

-- 3. Menu_Items table
CREATE TABLE Menu_Items (
    item_id INT PRIMARY KEY,
    item_name VARCHAR(50),
    description VARCHAR(100),
    price DECIMAL(8,2),
    category_id INT,
    FOREIGN KEY (category_id) REFERENCES Categories(category_id)
);

-- 4. Job_Roles table
CREATE TABLE Job_Roles (
    role_id INT PRIMARY KEY,
    role_name VARCHAR(50)
);

-- 5. Employees table
CREATE TABLE Employees (
    employee_id INT PRIMARY KEY,
    employee_name VARCHAR(50),
    phone VARCHAR(20),
    salary DECIMAL(8,2),
    role_id INT,
    FOREIGN KEY (role_id) REFERENCES Job_Roles(role_id)
);

-- 6. Orders table
CREATE TABLE Orders (
    order_id INT PRIMARY KEY,
    customer_id INT,
    employee_id INT,
    order_date DATE,
    order_time TIME,
    order_status VARCHAR(20),
    FOREIGN KEY (customer_id) REFERENCES Customers(customer_id),
    FOREIGN KEY (employee_id) REFERENCES Employees(employee_id)
);

-- 7. Order_Details table
CREATE TABLE Order_Details (
    detail_id INT PRIMARY KEY,
    order_id INT,
    item_id INT,
    quantity INT,
    price DECIMAL(8,2),
    FOREIGN KEY (order_id) REFERENCES Orders(order_id),
    FOREIGN KEY (item_id) REFERENCES Menu_Items(item_id)
);

-- 8. Payments table
CREATE TABLE Payments (
    payment_id INT PRIMARY KEY,
    order_id INT,
    payment_date DATE,
    amount DECIMAL(8,2),
    payment_method VARCHAR(30),
    payment_status VARCHAR(20),
    FOREIGN KEY (order_id) REFERENCES Orders(order_id)
);

-- STEP 3: Insert sample data

-- Customers
INSERT INTO Customers VALUES
(1, 'Erish Yuvan', 01710000001, 'erishyuvan@gmail.com'),
(2, 'Richard Kaynat', 01710000002, 'richardkaynat@gmail.com'),
(3, 'Jehfil Ehsan', 01710000003, 'jehfilehsan@gmail.com'),
(4, 'Sayan Mugdho', 01710000004, 'sayanmugdho@gmail.com');
-- Categories
INSERT INTO Categories VALUES
(1, 'Burger'),
(2, 'Pizza'),
(3, 'Drinks'),
(4, 'Dessert');

-- Menu items
INSERT INTO Menu_Items VALUES
(1, 'Beef Burger', 'Burger with beef', 350.00, 1),
(2, 'Chicken Burger', 'Burger with chicken', 280.00, 1),
(3, 'Cheese Pizza', 'Pizza with cheese', 650.00, 2),
(4, 'Chicken Pizza', 'Pizza with chicken', 800.00, 2),
(5, 'Fresh Lime', 'Fresh lime juice', 120.00, 3),
(6, 'Cold Coffee', 'Cold coffee drink', 180.00, 3),
(7, 'Brownie', 'Chocolate brownie', 220.00, 4);

-- Job roles
INSERT INTO Job_Roles VALUES
(1, 'Manager'),
(2, 'Chef'),
(3, 'Waiter'),
(4, 'Cashier');

-- Employees
INSERT INTO Employees VALUES
(1, 'Sumaiya Akter Shimu', '01810000001', 45000.00, 1),
(2, 'Tangila Akter Riya', '01810000002', 30000.00, 2),
(3, 'Foysal Hasan Emon', '01810000003', 18000.00, 3),
(4, 'Hamim Ahsan Yamin', '01810000004', 25000.00, 4);

-- Orders
INSERT INTO Orders VALUES
(1, 1, 3, '2026-11-25', '12:15:00', 'Completed'),
(2, 2, 3, '2026-11-25', '19:30:00', 'Completed'),
(3, 1, 4, '2026-11-26', '13:00:00', 'Completed'),
(4, 3, 3, '2026-11-26', '20:10:00', 'Preparing'),
(5, 4, 4, '2026-11-27', '14:20:00', 'Completed');

-- Order details
INSERT INTO Order_Details VALUES
(1, 1, 1, 2, 350.00),
(2, 1, 5, 2, 120.00),
(3, 2, 3, 1, 650.00),
(4, 2, 6, 2, 180.00),
(5, 3, 5, 1, 120.00),
(6, 4, 4, 1, 800.00),
(7, 4, 7, 2, 220.00),
(8, 5, 2, 2, 280.00);

-- Payments
INSERT INTO Payments VALUES
(1, 1, '2026-11-25', 940.00, 'Cash', 'Paid'),
(2, 2, '2026-11-25', 1010.00, 'Card', 'Paid'),
(3, 3, '2026-11-26', 120.00, 'Mobile Banking', 'Paid'),
(4, 5, '2026-11-27', 560.00, 'Cash', 'Paid');


-- STEP 4: Display all table data
SELECT * FROM Customers;
SELECT * FROM Categories;
SELECT * FROM Menu_Items;
SELECT * FROM Job_Roles;
SELECT * FROM Employees;
SELECT * FROM Orders;
SELECT * FROM Order_Details;
SELECT * FROM Payments;

-- STEP 5: Queries for the project requirements

-- Requirement 1: Show customer information
SELECT * FROM Customers;

-- Requirement 2: Show all food categories
SELECT * FROM Categories;

-- Requirement 3: Show menu items with their category names
SELECT Menu_Items.item_name, Menu_Items.price, Categories.category_name
FROM Menu_Items
JOIN Categories
ON Menu_Items.category_id = Categories.category_id;

-- Requirement 4: Show employees and their job roles
SELECT Employees.employee_name, Employees.phone,
       Job_Roles.role_name, Employees.salary
FROM Employees
JOIN Job_Roles
ON Employees.role_id = Job_Roles.role_id;

-- Requirement 5: Show all customer orders
SELECT * FROM Orders;

-- Requirement 6: Show food items in each order
SELECT Order_Details.order_id, Menu_Items.item_name,
       Order_Details.quantity, Order_Details.price
FROM Order_Details
JOIN Menu_Items
ON Order_Details.item_id = Menu_Items.item_id;

-- Requirement 7: Show order date, time and status
SELECT order_id, order_date, order_time, order_status
FROM Orders;

-- Requirement 8: Show payment information
SELECT * FROM Payments;

-- Requirement 9: Show order history of one customer
-- Change customer_id = 1 to see another customer's history.
SELECT Orders.order_id, Orders.order_date, Orders.order_status,
       Menu_Items.item_name, Order_Details.quantity
FROM Orders
JOIN Order_Details
ON Orders.order_id = Order_Details.order_id
JOIN Menu_Items
ON Order_Details.item_id = Menu_Items.item_id
WHERE Orders.customer_id = 1;

-- Requirement 10: Find the most popular food items
SELECT Menu_Items.item_name,
       SUM(Order_Details.quantity) AS total_sold
FROM Order_Details
JOIN Menu_Items
ON Order_Details.item_id = Menu_Items.item_id
GROUP BY Menu_Items.item_name
ORDER BY total_sold DESC;

-- Requirement 11A: Calculate daily restaurant revenue
SELECT payment_date, SUM(amount) AS daily_revenue
FROM Payments
WHERE payment_status = 'Paid'
GROUP BY payment_date;

-- Requirement 11B: Calculate monthly restaurant revenue
SELECT MONTH(payment_date) AS month_number,
       SUM(amount) AS monthly_revenue
FROM Payments
WHERE payment_status = 'Paid'
GROUP BY MONTH(payment_date);


-- STEP 6: Simple UPDATE examples

-- Change a customer's phone number
UPDATE Customers
SET phone = '01719999999'
WHERE customer_id = 1;

-- Change a food item's price
UPDATE Menu_Items
SET price = 370.00
WHERE item_id = 1;

-- Change an order's status
UPDATE Orders
SET order_status = 'Completed'
WHERE order_id = 4;


-- STEP 7: Simple DELETE example

-- Delete a customer who does not have any orders.
-- Customer 4 has an order in the sample data, so do not delete customer 4.
-- Example after adding a customer who has no orders:
-- DELETE FROM Customers WHERE customer_id = 10;


-- STEP 8: Simple search examples

-- Find customers by name
SELECT * FROM Customers
WHERE customer_name = 'Rahim Ahmed';

-- Find menu items with price greater than 300
SELECT * FROM Menu_Items
WHERE price > 300;

-- Show orders that are completed
SELECT * FROM Orders
WHERE order_status = 'Completed';

-- Show employees in descending salary order
SELECT * FROM Employees
ORDER BY salary DESC;


-- END OF RESTAURANT MANAGEMENT SYSTEM PROJECT
