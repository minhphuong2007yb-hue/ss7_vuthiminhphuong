create database Film;
use Film;
create table Phim(
phim_id int primary key,
phim_title varchar(255),
dao_dien varchar(255),
nam_phat_hanh int,
the_loai varchar(100),
diem_danh_gia decimal(3,1)
);
insert into Phim(phim_id, phim_title, dao_dien, nam_phat_hanh, the_loai, diem_danh_gia)
values
(1, 'Inception', 'Christopher Nolan', 2010, 'Khoa học viễn tưởng', 8.8),

(2, 'The Dark Knight', 'Christopher Nolan', 2008, 'Hành động', 9.0),

(3, 'Parasite', 'Bong Joon Ho', 2019, 'Tâm lý', 8.5),

(4, 'Mắt Biếc', 'Victor Vũ', 2019, 'Lãng mạn', 7.8),

(5, 'Interstellar', 'Christopher Nolan', 2014, 'Khoa học viễn tưởng', 8.6),

(6, 'Avengers: Endgame', 'Anthony Russo', 2019, 'Hành động', 8.4),

(7, 'Joker', 'Todd Phillips', 2019, 'Tâm lý', 8.4);

select *
from Phim 
where dao_dien = 'Christopher Nolan';

select *
from Phim
where nam_phat_hanh between 2010 and 2019;

select avg(diem_danh_gia) as diem_trung_binh
from Phim;

select *
from Phim
order by diem_danh_gia desc
limit 3;

