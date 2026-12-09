--Create database
CREATE DATABASE OnlineBookStore;

--Switch to the database


DROP TABLE IF EXISTS books;
CREATE TABLE books(
		Book_ID SERIAL PRIMARY KEY,
		Title VARCHAR (100),
		Author VARCHAR	(100),
		Genre VARCHAR	(50),
		Published_Year INT,	
		Price NUMERIC (10,2),
		Stock INT
);



--Import data into books table
COPY books(Book_ID, Title, Author, Genre, Published_Year, Price, Stock)
FROM '‪‪C:/Users/Prem/Downloads/Books.csv'
CSV HEADER;

SELECT * FROM Books;


DROP TABLE IF EXISTS Customers;
CREATE TABLE Customers(
	Customer_id SERIAL PRIMARY KEY,
	Name VARCHAR (100),
	Email VARCHAR (100),
	Phone VARCHAR (15),
	City VARCHAR (50),
	Country VARCHAR (150)
	
)


--Import data into books table
COPY Customers (Customer_id, Name, Email, Phone, City, Country)
FROM 'C:\Users\Prem\OneDrive\Desktop\Prem Learning\python by sagar youtuber\.venv\Lib\site-packages\jedi\third_party\django-stubs\django-stubs\db\backends\postgresql\SQL Project\Customers.csv'
CSV HEADER;

SELECT * FROM Customers;


DROP TABLE IF EXISTS orders;
CREATE TABLE orders(
	order_id SERIAL PRIMARY KEY,
	Customer_id INT REFERENCES Customers(Customer_id),
	Book_Id INT REFERENCES Books(Book_Id),
	Order_Date DATE,
	Quantity INT,
	Total_amount NUMERIC(10,2)
)

COPY orders(order_id, Customer_id, Book_Id, Order_Date, Quantity, Total_amount)
FROM 'C:\Users\Prem\OneDrive\Desktop\Prem Learning\python by sagar youtuber\.venv\Lib\site-packages\jedi\third_party\django-stubs\django-stubs\db\backends\postgresql\SQL Project\Orders.csv'
CSV HEADER;

SELECT * FROM orders;


--1) Retreive all the books in the "Fiction" genre:
SELECT *
FROM books
WHERE Genre = 'Fiction';


--2) Find books Published after the year 1950s:
SELECT * FROM books
WHERE published_year >= 1950;

--3) list all the customers from canada:
SELECT * FROM customers
WHERE country = 'Canada';

--4) Show Orders placed in November 2023:
SELECT * FROM Orders
WHERE order_date BETWEEN '2023-11-01' AND '2023-11-30';

--5) Retrieve the total stock of books available:
SELECT SUM(stock) AS total_stock
FROM books

--6) Find the details of the most expensive book:
SELECT * FROM Books
ORDER BY price  DESC LIMIT 1;

--7) Show all customers who ordered more than 1 qty of a book:
SELECT * FROM orders
WHERE quantity >1;

--8) Retrieve all the orders where the total amount exceeds $ 20:
SELECT * FROM orders
WHERE total_amount >20;

--9) list all genres available in the books table
SELECT DISTINCT genre FROM books;

--10) Find the book with lowest stock:
SELECT * FROM books
ORDER BY stock LIMIT 1;

--11) Calculate the total revenue generated from all orders:
SELECT SUM(total_amount) AS revenue FROM orders;

-- Advance Questions:
--1) Retreive the total number of books sold for each genre:

SELECT b.genre , SUM(o.quantity)
FROM orders o
JOIN books b ON o.book_id = b.book_id
GROUP BY b.genre;

--2) Find the average price of books in the "fantasy" genre:
SELECT AVG(price) AS average_price FROM books
WHERE genre = 'Fantasy';

--3) list customers who have placed at least 2 orders:
SELECT o.customer_id, c.name, COUNT(o.order_id) AS order_count
FROM orders o
JOIN customers c ON o.customer_id=c.customer_id
GROUP BY o.customer_id, c.name
HAVING COUNT (order_id) >2;


--4) find the most frequently ordered book:
SELECT o.book_id,b.title,  COUNT(o.order_id) AS ORDER_COUNT
FROM orders o
JOIN books b ON o.book_id =b.book_id
GROUP BY o.book_id, b.title
ORDER BY ORDER_COUNT DESC LIMIT 1;

--5) show the top 3 most expensive books of 'fantasy' genre:
SELECT * FROM books
WHERE genre = 'Fantasy'
ORDER BY price DESC LIMIT 3;


--6) Retrieve the total quantity of books sold by each author:
SELECT b.author, SUM(o.quantity) AS Total_books_sold
FROM Books b
JOIN orders o ON b.book_id = o.book_id
GROUP BY b.author


--7) List the cities where customers who spent over $30 are located:
SELECT DISTINCT c.city,o.total_amount 
FROM orders o
JOIN customers c ON o.customer_id = c.customer_id
WHERE o.total_amount >30;

--8) Find the customer who spent the most on orders:
SELECT c.name, SUM(o.total_amount) AS total_spent
FROM orders o
JOIN customers c ON o.customer_id = c.customer_id
GROUP BY  c.name
ORDER BY total_spent DESC LIMIT 1;

--9) calculate the stock remaining after fulfilling all orders: 
SELECT b.book_id, b.title, b.stock, COALESCE(SUM(o.quantity),0) AS Order_qty,
b.stock - COALESCE(SUM(o.quantity),0) AS remaining_qty
FROM books b
LEFT JOIN orders o ON b.book_id = o.book_id 
GROUP BY b.book_id
ORDER BY b.book_id ;
