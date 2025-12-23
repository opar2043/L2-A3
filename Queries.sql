create database vehicle_rental;

create table users(
  id serial primary key not null,
  name varchar(100),
  email varchar(150) unique not null,
  password int not null,
  role varchar(100) not null default 'cutomer',
  phone varchar(100)
)

insert into users (name , email ,password,role ,phone)
  values ('Rijoan Rashid', 'rijoan@gmail.com', 1234, 'customer', '01711111111'),
('Arafat Hossain', 'arafat@gmail.com', 1234, 'customer', '01722222222'),
('Nusrat Jahan', 'nusrat@gmail.com', 1234, 'customer', '01733333333'),
('Hasan Ali', 'hasan@gmail.com', 1234, 'customer', '01744444444'),
('Sadia Akter', 'sadia@gmail.com', 1234, 'customer', '01755555555'),
('Imran Khan', 'imran@gmail.com', 1234, 'customer', '01766666666'),
('Mehedi Hasan', 'mehedi@gmail.com', 1234, 'customer', '01777777777'),
('Farhan Rahman', 'farhan@gmail.com', 1234, 'customer', '01788888888'),
('Tania Sultana', 'tania@gmail.com', 1234, 'customer', '01799999999'),
('Admin User', 'admin@gmail.com', 1234, 'admin', '01800000000');

drop table users;
select * from users;

create table vehicle(
  id serial primary key not null,
  v_name varchar(100) not null,
  type varchar(50) not null,
  model varchar(100) not null,
  registration varchar(100) not null unique,
  rental_price int,
  availability varchar(50)
)

  insert into vehicle (v_name,type,model,registration,rental_price,availability)
  values 
('Toyota Axio', 'Sedan', '2019', 'DHA-1001', 3500, 'Available'),
('Honda Civic', 'Sedan', '2020', 'DHA-1002', 4500, 'Available'),
('Toyota Hiace', 'Van', '2018', 'DHA-1003', 6000, 'Booked'),
('Nissan X-Trail', 'SUV', '2021', 'DHA-1004', 7000, 'Available'),
('Mitsubishi Pajero', 'SUV', '2017', 'DHA-1005', 8000, 'Available'),
('Hyundai i10', 'Hatchback', '2019', 'DHA-1006', 2500, 'Booked'),
('Suzuki Swift', 'Hatchback', '2020', 'DHA-1007', 2800, 'Available'),
('BMW X5', 'Luxury', '2022', 'DHA-1008', 12000, 'Available'),
('Audi A6', 'Luxury', '2021', 'DHA-1009', 11000, 'Booked'),
('Toyota Noah', 'MPV', '2018', 'DHA-1010', 5000, 'Available');


drop table vehicle;
select * from vehicle;

create table bookings(
  id serial primary key not null,
  user_id int not null references users(id),
  v_id int not null references vehicle(id) ,
  start_date DATE not null,
  end_date DATE,
  total_cost numeric(10,2),
  booking_status varchar(50)
)

INSERT INTO bookings (user_id, v_id, start_date, end_date, total_cost, booking_status) VALUES
(1, 1, '2025-01-01', '2025-01-03', 7000.00, 'Confirmed'),
(2, 2, '2025-01-05', '2025-01-06', 4500.00, 'Completed'),
(3, 3, '2025-01-07', '2025-01-10', 18000.00, 'Confirmed'),
(4, 4, '2025-01-08', '2025-01-09', 7000.00, 'Cancelled'),
(5, 5, '2025-01-10', '2025-01-12', 16000.00, 'Confirmed'),
(6, 6, '2025-01-11', '2025-01-12', 2500.00, 'Completed'),
(7, 7, '2025-01-13', '2025-01-14', 2800.00, 'Confirmed'),
(8, 8, '2025-01-15', '2025-01-17', 24000.00, 'Confirmed'),
(9, 9, '2025-01-18', '2025-01-19', 11000.00, 'Completed'),
(10, 10, '2025-01-20', '2025-01-22', 10000.00, 'Confirmed');

drop table bookings;

  
-- query 1 ------------
select bookings.id as booking_id, name , v_name from users
  join bookings on bookings.user_id = users.id
  join vehicle on bookings.v_id = vehicle.id
  

-- query 2 ------------

select * from vehicle
  where not exists
  (select * from bookings where bookings.v_id = vehicle.id);


-- query 3 ------------
select * from vehicle
  where type = 'Car' and availability = 'Available'

-- query 4 ----------------
  
select v_name ,count(*)  from bookings 
join vehicle 
on bookings.v_id = vehicle.id
group by v_name
having count(*) > 2;
