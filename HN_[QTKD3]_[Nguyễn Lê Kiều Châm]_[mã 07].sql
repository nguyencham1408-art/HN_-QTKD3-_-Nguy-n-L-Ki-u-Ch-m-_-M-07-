-- Phần I : THIẾT KẾ VÀ KHỞI TẠO CSDL
-- Câu 1. Tạo CSDL và các bảng
create database HotelDB;
use HotelDB;

create table Guests (
guest_id INT AUTO_INCREMENT primary key,
guest_name VARCHAR(100), 
birthday DATE,
gender VARCHAR(10),
phone VARCHAR(15)
);

create table Rooms (
room_id INT AUTO_INCREMENT primary key,
room_number VARCHAR(10),
type VARCHAR(50),
price_per_night DECIMAL(10, 2)
);

create table Bookings (
booking_id INT AUTO_INCREMENT primary key,
guest_id INT, 
foreign key (guest_id) references Guests(guest_id),
room_id INT,
foreign key (room_id) references Rooms(room_id),
check_in_date DATE,
check_out_date DATE
);

-- Câu 2: Thêm dữ liệu
insert into Guests(guest_id,guest_name,birthday,gender,phone) values
(1,'Nguyen Van An', '1990-01-01', 'Nam', '0901111111'),
(2,'Tran Thi Binh', '1995-05-05', 'Nu', '0902222222'),
(3,'Le Van Cuong', '1988-08-08', 'Nam', '0903333333'),
(4,'Pham Thi Dung', '1992-02-02', 'Nu', '0904444444'),
(5,'Hoang Van Em', '2000-10-10', 'Nam', '0905555555'),
(6,'Do Thi Hoa', '1998-12-12', 'Nu', '0906666666'),
(7,'Vu Van Giang', '1985-03-03', 'Nam', '0907777777'),
(8,'Bui Thi Hang', '1993-07-07', 'Nu', '0908888888'),
(9,'Ngo Van Hung', '1991-09-09', 'Nam', '0909999999'),
(10,'Trinh Thi Khoi', '1996-04-04', 'Nu', '0910000000');

insert into Rooms(room_id,room_number,type,price_per_night) values
(1,'101', 'Standard', 500000),
(2,'102', 'Standard', 500000),
(3,'201', 'Deluxe', 1000000),
(4,'202', 'Deluxe', 1000000),
(5,'301', 'VIP', 2000000),
(6,'302', 'VIP', 2000000),
(7,'401', 'Standard', 550000),
(8,'402', 'Deluxe', 1100000),
(9,'501', 'President', 5000000),
(10,'103', 'Standard', 450000);

insert into Bookings(booking_id,guest_id,room_id,check_in_date,check_out_date) values
(2,1, 1, '2024-02-01', '2024-02-05'),
(3,2, 2, '2024-02-02', '2024-02-04'),
(4,3, 3, '2024-02-10', '2024-02-15'),
(5, 4, 4, '2024-02-12', '2024-02-14'),
(6, 5, 5, '2024-03-01', '2024-03-03'),
(7, 6, 6, '2024-03-05', '2024-03-10'),
(8, 7, 7, '2024-03-15', '2024-03-18'),
(9, 8, 8, '2024-04-01', '2024-04-05'),
(10,9, 9, '2024-04-10', '2024-04-12'),
(11,10, 10, '2023-12-25', '2023-12-28');

-- PHẦN 2: THAO TÁC DỮ LIỆU (DML)
-- Câu 3: Cập nhật dữ liệu
-- Cập nhật giá phòng (price_per_night) của phòng có loại "VIP" thành 2500000. 
update Rooms
set price_per_night = '2500000'
where type = 'VIP';

-- Cập nhật số điện thoại (phone) của khách hàng "Nguyen Van An" thành "0999999999".
update Guests 
set phone = '0999999999'
where guest_name = 'Nguyen Van An';

-- Câu 4: Cập nhật dữ liệu
-- Xóa các bản ghi đặt phòng trong bảng Bookings có ngày nhận phòng (check_in_date) trước ngày '2024-01-01'.
delete from Bookings
where check_in_date > '2024-01-01';

-- Xóa phòng có số phòng (room_number) là "103" khỏi bảng Rooms.
delete from Rooms
where room_number = '103';

-- PHẦN 3: TRUY VẤN DỮ LIỆU
-- Câu 5: Truy vấn cơ bản 
-- Lấy ra danh sách các phòng có loại (type) là "Deluxe"
select * from Rooms
where type = "Deluxe";

-- Lấy ra danh sách các khách hàng có giới tính (gender) là "Nam".
select * from Guests
where gender = "Nam";

-- Lấy ra các phòng có giá (price_per_night) từ 1,000,000 trở lên.
select * from Rooms
where price_per_night > '1,000,000';

-- Tìm kiếm các khách hàng có tên chứa chữ "Hoa".
select * from Guests
where guest_name like '%Hoa%';

-- Lấy ra thông tin của 5 lần đặt phòng mới nhất
select * from Bookings
order by check_in_date desc
limit 5;

-- Câu 6: Truy vấn nhiều bảng
-- Lấy ra danh sách gồm: Tên khách hàng (guest_name), Số phòng (room_number), Ngày nhận phòng (check_in_date) và Ngày trả phòng (check_out_date).
select g.guest_name,r.room_number,b.check_in_date,b.check_out_date
from Guests g
join Bookings b
on g.guest_id = b.guest_id
join Rooms r
on b.room_id = r.room_id;

-- Lấy ra tên khách hàng và loại phòng (type) mà họ đã đặt cho những đơn đặt phòng có giá trên 1,500,000.
select g.guest_name,r.type,b.check_in_date
from Guests g
join Bookings b
on g.guest_id = b.guest_id
join Rooms r
on b.room_id = r.room_id
where price_per_night > '1,500,000';

-- Hiển thị tên khách hàng và số ngày ở lại của từng lần đặt phòng (Gợi ý: Dùng hàm DATEDIFF(check_out_date, check_in_date) để tính số ngày, đặt tên cột là TotalDays).
select g.guest_name, DATEDIFF(check_out_date, check_in_date) as TotalDays
from Guests g
join Bookings b
on g.guest_id = b.guest_id
group by g.guest_name;

-- Hiển thị danh sách các phòng thuộc loại "Standard" và tên khách hàng đang đặt chúng.
select g.guest_name,r.type
from Guests g
join Bookings b
on g.guest_id = b.guest_id
join Rooms r
on b.room_id = r.room_id
where type = "Standard";

-- Câu 7: Truy vấn gom nhóm
-- Thống kê số lượng phòng theo từng loại phòng (type).

-- Tính giá phòng trung bình (price_per_night) của từng loại phòng.
select r.room_number, AVG(price_per_nigh) as avgprice_per_nigh
from Bookings b
join Rooms r
on b.room_id = r.room_id
group by r.room_number;

-- Tìm những loại phòng (type) có số lượng phòng lớn hơn hoặc bằng 2.













