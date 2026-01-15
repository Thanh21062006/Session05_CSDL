create database products;

use products;

create table product(
	product_id int primary key auto_increment,
    product_name varchar(100) not null,
    price decimal(10, 2),
    stock int,
    status enum('active', 'inactive') default 'active'
);

insert into product(product_name, price, stock)
value
	('trai cay', 100, 12),
    ('thuc pham', 200, 10),
    ('hoa pham', 150, 7);
    
update product
set status = 'inactive'
where product_id = 2;

select * from product
where status = 'active';

select * from product
where price > 100;

select * from product
where status = 'active' order by price asc;