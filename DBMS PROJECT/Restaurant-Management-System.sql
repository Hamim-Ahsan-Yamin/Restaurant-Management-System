-- STEP 3: Insert sample data

-- Customers
INSERT INTO Customers VALUES
(1, 'Erish Yuvan', '01710000001', 'erishyuvan@gmail.com'),
(2, 'Richard Kaynat', '01710000002', 'richardkaynat@gmail.com'),
(3, 'Jefil Ehsan', '01710000003', 'jefilehsan@gmail.com'),
(4, 'Sayan Mugdho', '01710000004', 'sayanmugdho@gmail.com');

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
(3, 'Foysal Hossain Emon', '01810000003', 18000.00, 3),
(4, 'Hamim Ahsan Yamin', '01810000004', 22000.00, 4);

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
