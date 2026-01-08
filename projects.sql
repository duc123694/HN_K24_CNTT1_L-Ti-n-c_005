create database livestream_management;
use livestream_management;

-- Bảng creator
create table creator (
    creator_id varchar(5) primary key,
    creator_name varchar(100) not null,
    creator_email varchar(100) not null unique,
    creator_phone varchar(15) not null unique,
    creator_platform varchar(50) not null
);

-- Bảng studio
create table studio (
    studio_id varchar(5) primary key,
    studio_name varchar(100) not null,
    studio_location varchar(100) not null,
    hourly_price decimal(10,2) not null,
    studio_status varchar(20) not null
);

-- Bảng LiveSession 
create table livesession (
    session_id int auto_increment primary key,
    creator_id varchar(5) not null,
    studio_id varchar(5) not null,
    session_date date not null,
    duration_hours int not null,
    foreign key (creator_id) references creator(creator_id),
    foreign key (studio_id) references studio(studio_id)
);

-- Bảng Payment
create table payment (
    payment_id int auto_increment primary key,
    session_id int not null,
    payment_method varchar(50) not null,
    payment_amount decimal(10,2) not null,
    payment_date date not null,
    foreign key (session_id) references livesession(session_id)
);

-- insert dữ liệu Creator
insert into creator values
('cr01','nguyen van a','a@live.com','0901111111','tiktok'),
('cr02','tran thi b','b@live.com','0902222222','youtube'),
('cr03','le minh c','c@live.com','0903333333','facebook'),
('cr04','pham thi d','d@live.com','0904444444','tiktok'),
('cr05','vu hoang e','e@live.com','0905555555','shopee live');

-- insert dữ liệu Studio
insert into studio values
('st01','studio a','ha noi',20.00,'available'),
('st02','studio b','hcm',25.00,'available'),
('st03','studio c','danang',30.00,'booked'),
('st04','studio d','ha noi',22.00,'available'),
('st05','studio e','can tho',18.00,'maintenance');

-- insert dữ liệu LiveSession
insert into livesession values
(1,'cr01','st01','2025-05-01',3),
(2,'cr02','st02','2025-05-02',4),
(3,'cr03','st03','2025-05-03',2),
(4,'cr01','st04','2025-05-04',5),
(5,'cr05','st02','2025-05-05',1);

-- insert dữ liệu payment
insert into payment values
(1,1,'cash',60.00,'2025-05-01'),
(2,2,'credit card',100.00,'2025-05-02'),
(3,3,'bank transfer',60.00,'2025-05-03'),
(4,4,'credit card',110.00,'2025-05-04'),
(5,5,'cash',25.00,'2025-05-05');

-- Cập nhật creator_platform của creator CR03 thành "YouTube"
update creator set creator_platform = 'youtube' where creator_id = 'cr03';

-- Xóa các payment có payment_method = 'Cash' và payment_date trước ngày 2025-05-03
delete from payment where payment_method = 'cash' and payment_date < '2025-05-03';

-- Liệt kê studio có studio_status = 'Available' và hourly_price > 20
select * from studio where studio_status = 'available' and hourly_price > 20;

-- Lấy thông tin creator (creator_name, creator_phone) có nền tảng là TikTok
select creator_name, creator_phone from creator where creator_platform = 'tiktok';

-- Hiển thị danh sách studio gồm studio_id, studio_name, hourly_price sắp xếp theo giá thuê giảm dần
select studio_id, studio_name, hourly_price from studio order by hourly_price desc;

-- Lấy 3 payment đầu tiên có payment_method = 'Credit Card'
select * from payment where payment_method = 'credit card' limit 3;

-- Hiển thị danh sách creator gồm creator_id, creator_name bỏ qua 2 bản ghi đầu và lấy 2 bản ghi tiếp theo
select creator_id, creator_name from creator limit 2 offset 2;

-- Hiển thị danh sách livestream gồm: session_id, creator_name, studio_name, duration_hours, payment_amount
select ls.session_id, c.creator_name, s.studio_name,ls.duration_hours, p.payment_amount from livesession ls
join creator c on ls.creator_id = c.creator_id
join studio s on ls.studio_id = s.studio_id
join payment p on ls.session_id = p.session_id;

-- Liệt kê tất cả studio và số lần được sử dụng (kể cả studio chưa từng được thuê)
select s.studio_id, s.studio_name,count(ls.session_id) as total_sessions from studio s left join livesession ls on s.studio_id = ls.studio_id group by s.studio_id, s.studio_name;

-- Tính tổng doanh thu theo từng payment_method
select payment_method,sum(payment_amount) as total_revenue from payment group by payment_method;

-- Lấy studio có hourly_price cao hơn mức trung bình của tất cả studio
select * from studio where hourly_price >(select avg(hourly_price) from studio);

-- Hiển thị creator_name, creator_email của những creator đã từng livestream tại Studio B
select distinct c.creator_name, c.creator_email from creator c 
join livesession ls on c.creator_id = ls.creator_id 
join studio s on ls.studio_id = s.studio_id
where s.studio_name = 'studio b';

-- Hiển thị báo cáo tổng hợp gồm: session_id, creator_name, studio_name, payment_method, payment_amount
select ls.session_id, c.creator_name, s.studio_name,p.payment_method, p.payment_amount from livesession ls
join creator c on ls.creator_id = c.creator_id
join studio s on ls.studio_id = s.studio_id
join payment p on ls.session_id = p.session_id;
