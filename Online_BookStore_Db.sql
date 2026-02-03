-- ONLINE BOOK STORE DATABASE
CREATE DATABASE IF NOT EXISTS online_book_store_db;
USE online_book_store_db;

-- Book_ID	Title	Author	Genre	Published_Year	Price	Stock

DROP TABLE IF EXISTS book;
CREATE TABLE book(
Book_ID INT PRIMARY KEY,
Title VARCHAR(100) NOT NULL,
Author VARCHAR(100),
Genre VARCHAR(50),
Published_Year INT,
Price NUMERIC(10,2),
Stock INT
);


CREATE TABLE book(
Book_ID INT PRIMARY KEY,
Title VARCHAR(100) NOT NULL,
Author VARCHAR(100),
Genre VARCHAR(50),
Published_Year INT,
Price NUMERIC(10,2),
Stock INT
);

-- Customer_ID	Name	Email	Phone	City	Country


DROP TABLE IF EXISTS customers;
CREATE TABLE customers(
Customer_ID INT PRIMARY KEY,
Name VARCHAR(100),
Email VARCHAR(100),
Phone VARCHAR(15),
City VARCHAR(50),
Country VARCHAR(100)
);

DROP TABLE IF EXISTS customers;
CREATE TABLE customers(
Customer_ID INT PRIMARY KEY,
Name VARCHAR(100),
Email VARCHAR(100),
Phone VARCHAR(15),
City VARCHAR(50),
Country VARCHAR(100)
);



DROP TABLE IF EXISTS orders;
CREATE TABLE orders (
    Order_ID INT PRIMARY KEY,
    Customer_ID INT,
    Book_ID INT,
    Order_Date DATE,
    Quantity INT,
    Total_Amount DECIMAL(10,2),
    FOREIGN KEY (Customer_ID) REFERENCES customers(Customer_ID),
    FOREIGN KEY (Book_ID) REFERENCES book(Book_ID)
);

SELECT * FROM book;
SELECT * FROM customers;
SELECT * FROM orders;

-- Retrieve all books in the "Fiction" Genre
SELECT * FROM book WHERE Genre = 'Fiction';

-- Find Books published after the year 1950
SELECT Genre FROM book WHERE Published_year > 1950; 

-- List all customers from canada
SELECT * FROM customers
WHERE Country = 'Canada';

-- Show order placed in November 2023
SELECT * FROM Orders 
WHERE Order_Date BETWEEN '2023-11-01' AND '2023-11-30';

-- Retrieve the total stock of books available
SELECT SUM(Stock) AS Total_Stock FROM book;

-- Find the details of the most expensive book
SELECT * FROM book ORDER BY price DESC LIMIT 1;

-- Show all customers who ordered more than 1 quantity of book
SELECT * FROM Orders WHERE Quantity > 1;

-- Retrieve all orders where the total amount exceeds $20
SELECT * FROM Orders WHERE Total_Amount > '20';

-- List all genres available in the book table
SELECT DISTINCT Genre FROM book;

-- Find the book with the lowest stock
SELECT * FROM book ORDER BY Stock;

-- Calculate the total revenue generated from all orders
SELECT SUM(Total_Amount) AS Revenue FROM Orders;

-- Retrive the total numbers  off books sold for each genre
SELECT Genre, SUM(Quantity) AS Total_Book_Sold
FROM Orders as o
JOIN book as b 
ON o.Book_ID = b.Book_ID GROUP BY Genre; 

-- Find the average price of books in the "Fantasy" genre
SELECT AVG(Price) FROM book WHERE Genre = 'Fantasy' ;

-- List customers who have  placed at least 2 orders
SELECT Customer_ID, COUNT(Order_ID) FROM Orders
GROUP BY Customer_ID
HAVING COUNT(Order_ID) >= 2;

-- Find the most frequently ordered book
SELECT Book_ID,COUNT(Order_ID) AS Order_Count 
FROM orders 
GROUP BY Book_ID 
ORDER BY Order_Count DESC;

-- Show the top 3  most expensive books of "Fantasy" genre
SELECT * FROM book WHERE Genre = 'Fantasy'
ORDER BY Price DESC LIMIT 3;

-- Retrieve the total quantity of booka sold by each author
SELECT b.Author, SUM(o.quantity)
FROM book AS b
INNER JOIN orders AS o
ON b.Book_ID = o.Book_ID 
GROUP BY b.Author;
 
-- List the cities where customers who spent over $30 are located 
SELECT DISTINCT c.City, o.Total_Amount 
FROM customers AS c
INNER JOIN orders AS o
ON c.Customer_ID = o.Customer_ID
WHERE o.Total_Amount > 30;

-- Find the customer who spent the most on ordera
SELECT c.Customer_ID, c.Name, SUM(o.Total_Amount) AS Spent_Amount
FROM orders AS o
INNER JOIN customers AS c ON o.Customer_ID = c.Customer_ID 
GROUP BY c.Customer_ID,c.Name
ORDER BY Spent_Amount DESC LIMIT 1;

-- Calculate the Stock remaining after fullfilling all orders
SELECT b.Book_ID,b.Title,b.Stock, COALESCE(SUM(o.Quantity),0) AS Order_Quantity, b.Stock - COALESCE(SUM(o.Quantity),0) AS Remaing_Quantity 
FROM book AS b
INNER JOIN orders AS o
ON b.Book_ID = o.Book_ID
GROUP BY b.Book_ID ORDER BY b.Book_ID;
