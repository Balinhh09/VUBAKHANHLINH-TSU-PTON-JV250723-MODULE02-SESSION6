CREATE DATABASE Goods;
USE Goods;

CREATE TABLE Categories(
	CategoryID INT PRIMARY KEY,
    CategoryName VARCHAR(100)
);

CREATE TABLE Products(
	ProductID INT PRIMARY KEY,
    ProductName VARCHAR(100),
    Price FLOAT,
    CategoryID INT,
    
    FOREIGN KEY (CategoryID) REFERENCES Categories(CategoryID)
);

insert into Categories values (1,'Books');
insert into Categories values (2,'Clothes');

insert into Products values (01, 'Truyen Dong Thoai', 21, 1);
insert into Products values (02, 'Tu Giac Va Ngan Nap', 126, 1);
insert into Products values (03, 'White T-Shirt', 98, 2);

update products
set Price = 28
where ProductID = 01;

delete from Products
where ProductID = 02;

select *
from Products
order by Price ASC;

select CategoryID, count(ProductID)
from Products
group by CategoryID;