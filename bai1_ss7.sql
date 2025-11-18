create database Ex_001;
use Ex_001;
create table Product(
product_id int primary key,
product_name varchar(255),
danh_muc varchar(100),
product_price int,
so_luong_ton int
);
insert into Product(product_id, product_name, danh_muc, product_price, so_luong_ton)
values 
(1, 'Laptop Dell XPS 13', 'Laptop', 28000000, 15),

(2, 'iPhone 14 Pro Max', 'Điện thoại', 32000000, 30),

(3, 'Bàn phím cơ Logitech', 'Phụ kiện', 2500000, 50),

(4, 'Laptop MacBook Air M2', 'Laptop', 29500000, 20),

(5, 'Samsung Galaxy S23 Ultra', 'Điện thoại', 26000000, 25),

(6, 'Chuột không dây Fuhlen', 'Phụ kiện', 450000, 100),

(7, 'Tai nghe Sony WH-1000XM5', 'Phụ kiện', 8500000, 40),

(8, 'Laptop HP Envy 15', 'Laptop', 24000000, 18);

select *
from Product where product_price between 20000000 and 30000000;

select *
from Product
where product_name like '%Laptop%';

select count(*) as so_luong_phu_kien
from Product
where danh_muc = 'Phụ kiện';

select *
from Product 
order by product_price desc
limit 3;