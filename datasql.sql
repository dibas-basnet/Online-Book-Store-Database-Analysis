--Creating Table Books
create table books(
Book_ID serial primary key,
Title varchar(50),
Author varchar(50),
Genre varchar(50),
Published_Year int,
Price numeric(10,2),
Stock int
);

--Creating Table Customers
create table customers(
Customer_ID serial primary key,
Name varchar(50),
Email varchar(50),
Phone varchar(50),
City varchar(50),
Country varchar(50)
);

--Creating Table Orders
create table orders(
Order_ID serial primary key,
Customer_ID int references customers(Customer_ID),
Book_ID	int references books(Book_ID),
Order_Date date,
Quantity int,
Total_Amount numeric(10,2)
);

/*changing title column from varchar(50) to varchar(100) since
the sql was not importing data as title column contains text exceeding 50 characters*/
alter table books
alter column Title type varchar(100);

--Copy data into books table
COPY books(Book_ID,Title,Author,Genre,Published_Year,Price,Stock)
from 'E:\Data Analysis\ST - SQL ALL PRACTICE FILES\All Excel Practice Files\Books.csv'
CSV HEADER;
Select * from books;

/*changing Country column from varchar(50) to varchar(100) since
the sql was not importing data as Country column contains text exceeding 50 characters*/
alter table customers
alter column Country type varchar(100);

--Copy data into table customers
COPY customers(Customer_ID,Name,Email,Phone,City,Country)
from 'E:\Data Analysis\ST - SQL ALL PRACTICE FILES\All Excel Practice Files\Customers.csv'
CSV Header;
Select * from customers;

--Copy data into table orders
copy orders(Order_ID,Customer_ID,Book_ID,Order_Date,Quantity,Total_Amount)
from 'E:\Data Analysis\ST - SQL ALL PRACTICE FILES\All Excel Practice Files\Orders.csv'
CSV HEADER;
Select * from orders;

Select * from books;
select * from customers;
select * from orders;


/* Advance Questions : */

-- 1) Retrieve the total number of books sold for each genre:
select b.genre, SUM(o.quantity)
from books b join orders o
on b.book_id=o.book_id
group by b.genre;

-- 2) Find the average price of books in the "Fantasy" genre:
select avg(price) from books
where genre='Fantasy';


-- 3) List customers who have placed at least 2 orders:
select customer_id,count(order_id) as order_count
from orders group by  customer_id
having count(customer_id)>=2;
--Alternative
select c.name,c.customer_id,count(o.order_id) from customers c join orders o
on c.customer_id=o.customer_id
group by c.customer_id,c.name
having count(o.order_id)>=2;

-- 4) Find the most frequently ordered book:
select b.book_id,b.title,count(o.order_id) from
books b join orders o
on b.book_id=o.book_id
group by b.book_id,b.title 
order by count(o.order_id) desc limit 1;

-- 5) Show the top 3 most expensive books of 'Fantasy' Genre :
select title,price from books
where genre='Fantasy' order by price desc limit 3;


-- 6) Retrieve the total quantity of books sold by each author:
select b.author,sum(o.quantity)
from books b join orders o
on b.book_id=o.book_id
group by b.author;

select * from orders;
-- 7) List the cities where customers who spent over $30 are located:
select distinct(c.city),o.total_amount
from customers c
join orders o on c.customer_id=o.customer_id
where o.total_amount>30;

-- 8) Find the customer who spent the most on orders:
select c.customer_id,c.name,sum(o.total_amount) from customers c
join orders o on c.customer_id=o.customer_id
group by c.customer_id,c.name
order by sum(o.total_amount) desc limit 3;


--9) Calculate the stock remaining after fulfilling all orders:
select b.book_id,b.title,b.stock,coalesce(sum(o.quantity),0) as order_quantity,
b.stock-coalesce(sum(o.quantity),0) as remaining_stock
from books b left join orders o
on b.book_id=o.book_id
group by b.book_id order by b.book_id;
