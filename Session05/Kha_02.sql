create database customers;

use customers;

create table customer(
	customer_id int primary key auto_increment,
    full_name varchar(255),
    email varchar(255) unique,
    city varchar(255),
    status enum('active', 'inactive') default 'active'
);

insert into customer(full_name, email, city)
value
	('Cao Tat Thanh', 'caotatthanh2008@gmail.com', 'HCM'),
    ('Tat Thanh', 'caotatthanh2001@gmail.com', 'HN'),
    ('Thanh', 'caotatthanh2002@gmail.com', 'HCM'),
    ('Cao Tat Thanh', 'caotatthanh2003@gmail.com', 'HN');
    
update customer
set status = 'inactive'
where customer_id = 5;
    
select * from customer order by full_name asc;

select * from customer
where city = 'HCM';

select * from customer
where city = 'HN' and status = 'active';