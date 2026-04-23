create database TASK;
use TASK;
create table Categorys (
category_id int PRIMARY KEY auto_increment NOT NULL,
category_name VARCHAR(100) NOT NULL,
description VARCHAR(255)
);
create table Books (
book_id int PRIMARY KEY AUTO_INCREMENT NOT NULL,
title VARCHAR(150) NOT NULL,
status INT DEFAULT 1,
publish_date DATE,
price DECIMAL(10,2),
category_id int not null,
foreign key (category_id) references Categorys (category_id)
);
create table BookOrders(
order_id  int PRIMARY KEY auto_increment NOT NULL,
customer_name VARCHAR(100) NOT NULL,
book_id int not null,
order_date date DEFAULT (CURRENT_DATE),
delivery_date DATE,

foreign key (book_id) references Books(book_id)
);

alter table books add author_name VARCHAR(100) NOT NULL;

insert into Categorys (category_name,description)
values 
('IT & Tech', 'Sách lập trình'),
 ('Business','Sách kinh doanh'), 
 ('Novel','Tiểu thuyết');
insert into books(title, status, publish_date, price,category_id, author_name) 
values ('Clean Code',1, '2020-05-10',500000,1,'Robert C. Martin'),
('Đắc Nhân Tâm',0, '2018-08-20',150000,2,'Dale Carnegie'),
('JavaScript Nâng cao',1, '2023-01-15',350000,1,'Kyle Simpson'),
('Nhà Giả Kim', 0, '2015-11-25', 120000, 3,'Paulo Coelho');
insert into BookOrders(order_id,customer_name,book_id,order_date,delivery_date) value (101, 'Nguyen Hai Nam', 1,'2025-01-10','2025-01-15'),(102, 'Tran Bao Ngoc', 3,'2025-02-05','2025-02-10'),(103, 'Le Hoang Yen', 4,'2025-03-12',null);
update books set price = price + 50000 where category_id = 1;
update BookOrders set delivery_date = '2025-12-31' where delivery_date is null;
DELETE FROM BookOrders WHERE order_date < '2025-02-01';
select title, author_name, status, case when status = 1 then 'Còn hàng' else 'Hết hàng' end stock from Books;
select title, price, category_name from Books b  join Categorys c on b.category_id = c.category_id;
select



