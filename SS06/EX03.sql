use Goods;

-- Tìm các sản phẩm có giá nằm trong một khoảng cụ thể.
select *
from Products
where Price between 20 and 100;

-- Tìm các sản phẩm có tên chứa một chuỗi ký tự nhất định.
select *
from Products
Where ProductName like '%a%';

-- Tính giá trung bình của sản phẩm cho mỗi danh mục.
select       
	CA.CategoryID,
	CA.CategoryName,
    avg(P.Price) as AveragePrice
from Products as P
inner join Categories as CA on P.CategoryID = CA.CategoryID
group by       
	CA.CategoryID,
	CA.CategoryName;
    
-- Tìm những sản phẩm có giá cao hơn mức giá trung bình của toàn bộ sản phẩm
select *
from Products as P
where P.Price > (select avg(Price) as AVGPrice
						from Products);

-- Tìm sản phẩm có giá thấp nhất cho từng danh mục.
select
	CA.CategoryID,
    CA.CategoryName,
    min(P.Price)
from Products as P
inner join Categories as CA on P.CategoryID = CA.CategoryID
group by 
	CA.CategoryID,
    CA.CategoryName;
