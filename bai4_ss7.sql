create database Food;
use Food;
create table food(
food_id int primary key,
food_name varchar(255),
danh_muc varchar(100), -- 'Món chính', 'Khai vị', 'Tráng miệng', 'Đồ uống'
food_price int,
trang_thai_phuc_vu varchar(50) -- 'Đang phục vụ', 'Tạm ngưng'
);
insert into food(food_id, food_name, danh_muc, food_price, trang_thai_phuc_vu)
values
(1, 'Phở Bò Tái', 'Món chính', 50000, 'Đang phục vụ'),

(2, 'Cơm Gà Xối Mỡ', 'Món chính', 45000, 'Đang phục vụ'),

(3, 'Gỏi Cuốn Tôm Thịt', 'Khai vị', 30000, 'Đang phục vụ'),

(4, 'Bún Bò Huế', 'Món chính', 55000, 'Tạm ngưng'),

(5, 'Nước Cam Ép', 'Đồ uống', 25000, 'Đang phục vụ'),

(6, 'Chè Hạt Sen', 'Tráng miệng', 20000, 'Đang phục vụ'),

(7, 'Cà Phê Sữa Đá', 'Đồ uống', 22000, 'Đang phục vụ'),

(8, 'Bò Lúc Lắc', 'Món chính', 70000, 'Đang phục vụ');

select *
from food
where danh_muc in ('Món chính', 'khai vị');

select *
from food
where food_price = (
   select min(food_price)
   from food
   where trang_thai_phuc_vu = 'Đang phục vụ'
) and trang_thai_phuc_vu = 'Đang phục vụ';

select *
from food
where food_name like '%Bò%';

select * 
from food
order by food_price asc 
limit 3;

