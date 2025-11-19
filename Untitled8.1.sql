create database kkk;
use kkk;
CREATE TABLE Products (
    product_id INT PRIMARY KEY,
    product_name VARCHAR(255),
    price DECIMAL(10,2),
    stock_quantity INT
);

INSERT INTO Products (product_id, product_name, price, stock_quantity) VALUES
(1, 'Laptop Dell', 15000000, 10),
(2, 'Điện thoại Samsung', 12000000, 15),
(3, 'Tai nghe Sony', 2000000, 25),
(4, 'Bàn phím cơ', 1500000, 30),
(5, 'Chuột không dây', 500000, 50);

CREATE TABLE Customers (
    customer_id INT PRIMARY KEY,
    customer_name VARCHAR(255),
    city VARCHAR(100)
);

INSERT INTO Customers (customer_id, customer_name, city) VALUES
(1, 'Nguyễn Văn A', 'Hanoi'),
(2, 'Trần Thị B', 'HCM'),
(3, 'Lê Văn C', 'Hanoi'),
(4, 'Phạm Thị D', 'Đà Nẵng');

CREATE TABLE Orders (
    order_id INT PRIMARY KEY,
    customer_id INT,
    order_date DATE,
    total_amount DECIMAL(10,2),
    FOREIGN KEY (customer_id) REFERENCES Customers(customer_id)
);

INSERT INTO Orders (order_id, customer_id, order_date, total_amount) VALUES
(1, 1, '2023-10-01', 17000000),
(2, 2, '2023-10-02', 12000000),
(3, 1, '2023-10-05', 2500000),
(4, 3, '2023-10-06', 2000000);

SELECT COUNT(*) AS total_products FROM Products;
SELECT SUM(total_amount) AS total_revenue FROM Orders;
SELECT AVG(price) AS average_price FROM Products;
SELECT MAX(total_amount) AS max_order_amount FROM Orders;
SELECT MIN(total_amount) AS min_order_amount FROM Orders;
SELECT COUNT(*) AS hanoi_customers_count FROM Customers WHERE city = 'Hanoi';

cREATE TABLE Employees (
    employee_id INT PRIMARY KEY,
    full_name VARCHAR(255),
    department VARCHAR(100),
    salary DECIMAL(15,2),
    hire_date DATE
    );
    select count(*) as number_of_employees
    from employees;
    select sum(salary)as total_monthly_salary
    from employees;
    SELECT AVG(salary) AS average_salary
FROM Employees;
SELECT MAX(salary) AS highest_salary
FROM Employees;
SELECT MIN(salary) AS lowest_salary
FROM Employees;
SELECT MIN(hire_date) AS earliest_hire_date
FROM Employees;
SELECT SUM(salary) AS it_department_salary
FROM Employees
WHERE department = 'IT';
CREATE TABLE Books (
    book_id INT PRIMARY KEY,
    title VARCHAR(255),
    author VARCHAR(255),
    publication_year INT,
    pages INT
);

CREATE TABLE BorrowingRecords (
    record_id INT PRIMARY KEY,
    book_id INT,
    borrow_date DATE,
    FOREIGN KEY (book_id) REFERENCES Books(book_id)
);

SELECT COUNT(*) AS total_books FROM Books;
SELECT SUM(pages) AS total_pages_in_library FROM Books;
SELECT AVG(pages) AS average_pages_per_book FROM Books;
SELECT MIN(publication_year) AS oldest_book_year FROM Books;
SELECT MAX(publication_year) AS newest_book_year FROM Books;
SELECT MIN(borrow_date) AS first_borrow_date FROM BorrowingRecords;
SELECT COUNT(*) AS books_after_2000 FROM Books WHERE publication_year > 2000;


CREATE TABLE Products (
    product_id INT PRIMARY KEY,
    product_name VARCHAR(255),
    category VARCHAR(100),
    price DECIMAL(10,2)
);

CREATE TABLE Orders (
    order_id INT PRIMARY KEY,
    customer_id INT,
    order_date DATE,
    total_amount DECIMAL(10,2)
);
SELECT category, COUNT(*) AS number_of_products
FROM Products
GROUP BY category;
SELECT customer_id, SUM(total_amount) AS total_spent
FROM Orders
GROUP BY customer_id;
SELECT category, 
       COUNT(*) AS product_count, 
       AVG(price) AS avg_price, 
       MAX(price) AS max_price, 
       MIN(price) AS min_price
FROM Products
GROUP BY category;
SELECT customer_id, SUM(total_amount) AS total_spent
FROM Orders
GROUP BY customer_id
HAVING SUM(total_amount) > 1000;
SELECT category, COUNT(*) AS product_count
FROM Products
GROUP BY category
HAVING COUNT(*) > 5;
SELECT customer_id, SUM(total_amount) AS total_spent
FROM Orders
GROUP BY customer_id
ORDER BY total_spent DESC
LIMIT 3;