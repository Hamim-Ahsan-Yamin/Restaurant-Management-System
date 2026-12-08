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



