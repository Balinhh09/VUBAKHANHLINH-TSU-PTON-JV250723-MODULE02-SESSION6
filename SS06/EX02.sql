use Goods;

create table Customers(
	CustomerID int primary key,
    CustomerName varchar(50),
    Email varchar(50)
);

create table Orders(
	OrderID int primary key,
    CustomerID int,
    OrderDate date,
    
    foreign key (CustomerID) references Customers(CustomerID)
);

create table OrderDetails(
	OrderID int,
    ProductID int,
    Quantity int,
    Price float,
    
    foreign key (OrderID) references Orders(OrderID),
	foreign key (ProductID) references Products(ProductID)
);

insert into Orders values (1, 1, '2025-01-4');
insert into Orders values (2, 1, '2025-01-4');
insert into Orders values (3, 2, '2025-02-23');

insert into Customers values (3, 'Doan Van C', 'C@email.com');

insert into OrderDetails values (1, 1, 4, 112);
insert into OrderDetails values (2, 2, 5, 490);
insert into OrderDetails values (3, 1, 6, 168);

-- Thêm 2 khách hàng mới vào bảng customers
insert into Customers values (1, 'Nguyen Van A', 'A@email.com');
insert into Customers values (2, 'Tran Thi B', 'B@email.com');

-- Liệt kê những khách hàng đã có ít nhất một đơn hàng
select 
    CU.CustomerID,
    CU.CustomerName
from Customers as CU
inner join Orders as O
on CU.CustomerID = O.CustomerID
group by 
    CU.CustomerID,
    CU.CustomerName;

-- Tìm những khách hàng chưa từng đặt đơn hàng nào.
select 
    CU.CustomerID,
    CU.CustomerName
from Customers as CU
left join Orders as O
on CU.CustomerID = O.CustomerID
where O.OrderID is null;

-- Tính toán tổng doanh thu mà mỗi khách hàng đã mang lại.
select 
	CU.CustomerID,
	CU.CustomerName,
    sum(OD.Price) as TotalRevenue
from Customers as CU
inner join Orders as O on CU.CustomerID = O.CustomerID
inner join OrderDetails as OD on O.OrderID = OD.OrderID
group by 
	CU.CustomerID,
	CU.CustomerName;
    
-- Xác định khách hàng đã mua sản phẩm có giá cao nhất.
select 
	CU.CustomerID,
    CU.CustomerName
from Customers as CU
inner join Orders as O on CU.CustomerID = O.CustomerID
inner join OrderDetails as OD on O.OrderID = OD.OrderID
inner join Products as P on OD.ProductID = P.ProductID
where P.Price = (select max(Price) as ExpensiveThing
				 from Products);
