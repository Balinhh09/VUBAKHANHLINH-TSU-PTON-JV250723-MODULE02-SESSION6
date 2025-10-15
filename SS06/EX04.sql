use Goods;

-- Thêm một đơn hàng mới vào bảng orders và chi tiết của đơn hàng đó vào bảng order_details.
insert into Orders values (4, 3, '2025-03-24');

insert into OrderDetails values (4, 3, 1, 98);

-- Tính tổng doanh thu của toàn bộ cửa hàng.
select sum(OD.Price) as TotalRevenue
from OrderDetails as OD;

-- Tính doanh thu trung bình của mỗi đơn hàng.
select sum(OD.Price) / count(O.OrderID) as AverageRevenue
from OrderDetails as OD
inner join Orders as O on O.OrderID = OD.OrderID;

-- Tìm và hiển thị thông tin của đơn hàng có doanh thu cao nhất.
select *
from OrderDetails
order by Price desc
limit 1;

-- Tìm và hiển thị danh sách 3 sản phẩm bán chạy nhất dựa trên tổng số lượng đã bán.
select 
    P.ProductID,
    P.ProductName,
	sum(OD.Quantity) as TotalQuantitySold
from OrderDetails as OD
inner join Products as P on OD.ProductID = P.ProductID
group by 
    P.ProductID,
    P.ProductName
order by TotalQuantitySold desc
limit 3;
