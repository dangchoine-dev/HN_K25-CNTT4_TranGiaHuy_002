create database nmcsdl;
use nmcsdl;
create table movies (
	movie_id varchar(5),
    title varchar(50),
    genre varchar(50),
    duration int,
    ticket_price decimal(10,2),
    `status` varchar(20)  -- email ('Showing', 'Coming Soon', 'ended') not null
);
create table customers (
	customer_id varchar(5),
    full_name varchar(100),
    email varchar(100),
    phone varchar(15),
    customer_type varchar(50)
);
create table bookings (
	booking_id int,
    movie_id varchar(5),
    customer_id varchar(5),
    booking_date date,
    seat_number varchar(10)
);
create table payments (
	payment_id int,
    booking_id int,
    amount decimal(10,2),
    payment_method varchar(50),
    foreign key (booking_id) references bookings(booking_id)
 );
 -- yeu cau bo sung
alter table movies
modify duration int not null check(duration >0),
modify `status` varchar(20) default 'Coming Soon' ,
add release_year int;
SELECT * FROM nmcsdl.payments;
-- phan2 chen du lieu va thao tac
insert into movies  values
('V01', 'Lật Mặt 7', 'Gia đình', 138, 100000.00, 'Showing', 2024),
('V02', 'Dune 2', 'Hành động', 166, 120000.00, 'Ended', 2024),
('V03', 'Conan 27', 'Hoạt hình', 110, 90000.00, 'Showing', 2024),
('V04', 'Mai', 'Tâm lý', 131, 100000.00, 'Ended', 2024),
('V05', 'Joker 2', 'Tâm lý', 138, 150000.00, 'Showing', 2024) ;
insert into customers values
('C01', 'Phạm Minh Tuấn', 'tuan.pm@gmail.com', '0912223344', 'VIP'),
('C02', 'Nguyễn Thu Thủy', 'thuy.nt@gmail.com', '0987778899', 'Standard'),
('C03', 'Trần Trung Kiên', 'kien.tt@gmail.com', '0944556677', 'Student'),
('C04', 'Hoàng Bảo Yến', 'yen.hb@gmail.com', '0966112233', 'Standard'),
('C05', 'Ngô Quang Huy', 'huy.nq@gmail.com', '0977889900', 'VIP') ;
insert into bookings  values
(1, 'V01', 'C01', '2025-11-10', 'A12'),
(2, 'V03', 'C03', '2025-11-12', 'B05'),
(3, 'V05', 'C05', '2025-11-15', 'F01'),
(4, 'V01', 'C02', '2025-12-01', 'A13'),
(5, 'V03', 'C01', '2025-12-05', 'C10'),
(6, 'V05', 'C04', '2025-12-10', 'G08') ;
insert into payments values
(1, 1, 100000.00, 'Ví điện tử'),
(2, 2, 90000.00, 'Tiền mặt'),
(3, 3, 150000.00, 'Thẻ') ;
-- yeu cau cap nhat xoa
set sql_safe_updates = 0;
update customers 
set customer_type = 'C02'
where customer_id = 'VIP';
update movies 
set ticket_price = ticket_price - ticket_price *(5/100)
where genre = 'Tâm lý';
delete from payments
where amount < 100000;
update movies 
set `status` = 'Ended'
where release_year < 2024;
update bookings
set seat_number = 'S00'
where customer_id = 'C01'
and ( seat_number is null or seat_number = '')
and (booking_date >='2025-11-01')
and (booking_date <= '2025-11-30');
-- phan3 truy van du lieu
-- 3.1: Liệt kê phim có giá vé từ 80,000 đến 120,000.

select title 
from Movies
where ticket_price >=80000 and ticket_price <= 120000;
-- 3.2 Lấy full_name, email của khách hàng họ 'Nguyễn'.
select full_name, email
from Customers
where full_name like 'Nguyễn%';
-- 3.3 Hiển thị title, genre, sắp xếp theo duration giảm dần.
select title, genre
from Movies
order by duration desc;
-- 3.4 Lấy ra 3 bộ phim mới nhất (theo release_year).
select title 
from Movies
order by release_year desc
limit 3;
-- 3.5 Hiển thị đơn đặt vé diễn ra trong tháng 11/2025.
select booking_id
from Bookings
where (booking_date >='2025-11-01')
and (booking_date <= '2025-11-30');
-- 3.6 Tìm phim có tên bắt đầu bằng 'L' hoặc kết thúc bằng 'i'.
select title
from Movies 
where title like 'L%' or title like '%i';
-- 3.
select full_name 
from customers 
order by full_name asc;
-- nang cao
-- 1 thong ke moi the loai co bao nhieu bo phim
select genre, count(movie_id) as so_phim
from movies
group by genre;
-- 4 phim chx tung dc dat ve
select movies.title
from movies
left join bookings on movies.movie_id = bookings.movie_id
where bookings.booking_id is null;


