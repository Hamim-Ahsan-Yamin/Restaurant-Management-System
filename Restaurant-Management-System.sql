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