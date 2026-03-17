-- tạo bảng products
create table products (
    id serial primary key,
    name varchar(100),
    category varchar(100),
    price decimal(10,2),
    stock int
);

-- dữ liệu mẫu
insert into products (name, category, price, stock) values
('Laptop Dell', 'Electronics', 1500.00, 5),
('Chuột Logitech', 'Electronics', 25.50, 50),
('Bàn phím Razer', 'Electronics', 120.00, 20),
('Tủ lạnh LG', 'Home Appliances', 800.00, 3),
('Máy giặt Samsung', 'Home Appliances', 600.00, 2);


-- 1. thêm sản phẩm mới
insert into products (name, category, price, stock)
values ('Điều hòa Panasonic', 'Home Appliances', 400.00, 10);

-- 2. cập nhật stock của laptop dell
update products
set stock = 7
where name = 'Laptop Dell';

-- 3. xóa sản phẩm có stock = 0
delete from products
where stock = 0;

-- 4. liệt kê tất cả sản phẩm theo giá tăng dần
select *
from products
order by price asc;

-- 5. liệt kê danh mục duy nhất
select distinct category
from products;

-- 6. sản phẩm có giá từ 100 đến 1000
select *
from products
where price between 100 and 1000;

-- 7. sản phẩm có tên chứa LG hoặc Samsung
select *
from products
where name ilike '%LG%'
or name ilike '%Samsung%';

-- 8. hiển thị 2 sản phẩm đầu tiên theo giá giảm dần
select *
from products
order by price desc
limit 2;

-- lấy sản phẩm từ thứ 2 đến thứ 3
select *
from products
order by price desc
limit 2 offset 1;