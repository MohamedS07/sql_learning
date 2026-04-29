CREATE TABLE Books (
book_id SERIAL PRIMARY KEY,
title VARCHAR(100) NOT NULL,
author VARCHAR(100) NOT NULL,
category VARCHAR(50),
price DECIMAL(6,2)
);
CREATE TABLE Members (
member_id SERIAL PRIMARY KEY,
member_name VARCHAR(100) NOT NULL,
membership_date DATE NOT NULL,
city VARCHAR(50)
);
CREATE TABLE Borrow (
borrow_id SERIAL PRIMARY KEY,
book_id INT REFERENCES Books(book_id),
member_id INT REFERENCES Members(member_id),
borrow_date DATE NOT NULL,
return_date DATE
);
CREATE TABLE Staff (
staff_id SERIAL PRIMARY KEY,
staff_name VARCHAR(100) NOT NULL,
role VARCHAR(50),
hire_date DATE NOT NULL
);
-- =========================
-- Insert Data
-- =========================
-- Books
INSERT INTO Books (title, author, category, price) VALUES
('The Science of Everything', 'John Smith', 'Science', 450.00),
('Modern Physics', 'Albert Newton', 'Science', 600.00),
('Shakespeare Stories', 'William Shakespeare', 'Literature', 300.00),
('Data Structures in Python', 'Guido Rossum', 'Technology', 750.00),
('Database Systems', 'C.J. Date', 'Technology', 800.00),
('AI for Beginners', 'Andrew Ng', 'Technology', 950.00),
('The Art of Poetry', 'Maya Angelou', 'Literature', 400.00),
('World History', 'Peter Johnson', 'History', 550.00),
('Ancient Civilizations', 'Laura King', 'History', 500.00),
('Chemistry Essentials', 'Marie Curie', 'Science', 700.00);
-- Members
INSERT INTO Members (member_name, membership_date, city) VALUES
('Anita Sharma', '2022-01-15', 'Chennai'),
('Ravi Kumar', '2021-11-20', 'Bangalore'),
('Priya Menon', '2022-06-10', 'Chennai'),
('Karthik Nair', '2023-02-05', 'Mumbai'),
('Sneha Patel', '2023-05-18', 'Chennai'),
('Arjun Reddy', '2021-09-12', 'Hyderabad'),
('Meera Iyer', '2022-12-25', 'Mumbai'),
('Vikram Singh', '2023-01-10', 'Delhi');
-- Borrow
INSERT INTO Borrow (book_id, member_id, borrow_date, return_date)
VALUES
(1, 1, '2023-07-01', '2023-07-10'),
(2, 1, '2023-07-15', NULL),
(3, 2, '2023-07-03', '2023-07-20'),
(4, 3, '2023-07-05', NULL),
(5, 3, '2023-07-10', '2023-07-22'),
(6, 4, '2023-07-07', NULL),
(7, 5, '2023-07-09', '2023-07-18'),
(8, 6, '2023-07-11', NULL),
(9, 7, '2023-07-12', '2023-07-28'),
(10, 8, '2023-07-14', NULL),
(2, 2, '2023-07-16', NULL),
(3, 5, '2023-07-17', NULL),
(4, 6, '2023-07-18', '2023-07-30'),
(5, 7, '2023-07-19', NULL),
(1, 8, '2023-07-20', '2023-07-29');
-- Staff
INSERT INTO Staff (staff_name, role, hire_date) VALUES
('Suresh Kumar', 'Librarian', '2020-03-15'),
('Lakshmi Narayan', 'Assistant Librarian', '2021-06-01'),
('Deepa Rani', 'Clerk', '2019-08-20'),
('Ajay Verma', 'Manager', '2018-11-10');

