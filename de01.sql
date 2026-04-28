create database sales_management;
use sales_management;

create table customers(
	customer_id int primary key auto_increment,
    customer_name varchar(255) not null,
    email varchar(255) not null unique,
    phone varchar(20),
    address varchar(255)
);

create table products (
	product_id int primary key auto_increment,
    product_name varchar(255) not null,
    brand varchar(255),
    price decimal (15, 2) not null,
    stock int default 0
);

create table orders(
	order_id int primary key auto_increment,
    order_date datetime default current_timestamp,
    total_amount decimal(15, 2) default 0,
    customer_id int,
    constraint fk_order_customer foreign key (customer_id) references customers(customer_id)
);

 create table order_detail(
	order_id int,
    product_id int,
    quantity int not null,
    selling_price decimal(15, 2) not null,
    primary key (order_id, product_id),
    constraint fk_order_detail foreign key (order_id) references orders(order_id),
    constraint fk_customer_detail foreign key (product_id) references products(product_id)
 );
 
 -- thêm cột ghi chú
 alter table orders add column note varchar(255);
 
 -- đổi tên cột
 alter table products change column
 brand house_brand varchar(255);
 
-- xóa bảng
drop table order_detail;
drop table orders;

insert into customers 
values
(1, 'Tran Quang Thien', 'thien@gmail.com', '0927519732', 'hcm'),
(2, 'Tran Quang A', 'thiena@gmail.com', '0927519732', 'hcm'),
(3, 'Tran Quang B', 'thienb@gmail.com', '0927519732', 'hn'),
(4, 'Tran Quang C', 'thienc@gmail.com', '0927519732', 'dn'),
(5, 'Tran Quang D', 'thiend@gmail.com', '0927519732', 'qn');

insert into products
values
(1, 'iphone 15', 'apple', 25000000, 10),
(2, 'macbook', 'apple', 45000000, 5),
(3, 'galary', 'samsung', 20000000, 15),
(4, 'ipad', 'apple', 55000000, 8),
(5, 'mouse logitech', 'logitech', 1000000, 36);

insert into orders (order_id, order_date, total_amount, customer_id)
values
(101, '2026-04-01', 70000000, 1),
(102, '2026-04-05', 70000000, 3),
(103, '2026-04-06', 70000000, 5),
(104, '2026-04-09', 70000000, 1),
(105, '2026-04-02', 70000000, 3);

insert into order_detail 
values
(101, 1, 1, 25000000),
(102, 2, 1, 12000000),
(103, 3, 1, 5000000),
(104, 4, 1, 8000000),
(105,5, 1, 19000000);

 SET SQL_SAFE_UPDATES = 0;
-- tăng giá bán thêm 10%
update products
set price = price * 1.1
where house_brand = 'apple';

delete from customers
where phone is null;

-- tìm
select * from products
where price between 10000000 and 20000000;

-- liệt kê danh sách
	select products.product_name
	from products, order_detail
	where products.product_id = order_detail.product_id
	and order_detail.order_id = 'DH001';

-- tìm khách
select customer_name from bought
where product_name = 'MacBook Air M2';





