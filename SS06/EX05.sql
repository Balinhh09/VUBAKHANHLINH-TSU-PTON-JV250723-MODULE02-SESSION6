use Goods;

insert into Customers values (4, 'Nguyen Thi D', 'D@gmail.com');
insert into Customers values (5, 'Vu Thi E', 'E@gmail.com');
insert into Customers values (6, 'Cao Van G', 'G@gmail.com');

insert into Products values (4, 'Iphone14', 133, 3);
insert into Products values (5, 'Oppo', 119, 3);
insert into Products values (6, 'Jeans', 35, 2);
insert into Products values (7, 'Sneakers', 42, 2);

insert into Categories values (3, 'Smart-phone');

insert into Orders values (5, 4, '2025-02-04');
insert into Orders values (6, 5, '2025-03-23');
insert into Orders values (7, 6, '2025-04-13');


insert into OrderDetails value (5, 4, 2, 266);
insert into OrderDetails value (6, 5, 3, 357);

-- Liệt kê sản phẩm cùng với tên danh mục tương ứng.
select 
	P.ProductName,
    CA.CategoryName
from Products as P
inner join Categories as CA on P.CategoryID = CA.CategoryID;

-- Đếm số đơn hàng của từng khách hàng.
select 
	CU.CustomerID,
    CU.CustomerName,
    count(O.OrderID)
from Customers as CU
inner join Orders as O on CU.CustomerID = O.CustomerID
group by 
	CU.CustomerID,
    CU.CustomerName;
    
-- Xác định 5 khách hàng có tổng doanh thu chi tiêu cao nhất.
select
	CU.CustomerID,
    CU.CustomerName,
    sum(OD.Price) as TotalRevenue
from Customers as CU
inner join Orders as O on CU.CustomerID = O.CustomerID
inner join OrderDetails as OD on O.OrderID = OD.OrderID
group by 
	CU.CustomerID,
    CU.CustomerName
order by TotalRevenue desc
limit 5;

-- Tìm các sản phẩm chưa từng xuất hiện trong bất kỳ đơn hàng nào.
select 
	P.ProductID,
    P.ProductName,
    P.Price
from Products as P
left join OrderDetails as OD on P.ProductID = OD.ProductID
where OD.ProductID is null
group by 
	P.ProductID,
    P.ProductName;
    
-- Tìm những khách hàng đã mua sản phẩm thuộc danh mục có số lượng sản phẩm lớn nhất.
select distinct
    CU.CustomerID,
    CU.CustomerName
from Customers as CU
inner join Orders as O on CU.CustomerID = O.CustomerID
inner join OrderDetails as OD on O.OrderID = OD.OrderID
inner join Products as P on OD.ProductID = P.ProductID
where
	P.CategoryID =
    (select P.CategoryID 
	 from Products 
	 group by P.CategoryID
	 order by count(P.ProductID) desc
	 limit 1);

select *
from Customers;
select *
from Orders;
select *
from OrderDetails;
select *
from Products;
select *
from Categories;