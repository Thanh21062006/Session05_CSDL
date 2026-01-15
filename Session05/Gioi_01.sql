create database orders;

use orders;

create table orders(
	order_id int primary key auto_increment,
    customer_id int,
    total_amount decimal(10, 2),
    order_date date,
    status enum('pending', 'completed', 'cancelled')
);

insert into orders(customer_id, total_amount, order_date, status)
value
	(1, 100, '2025-12-15', 'pending'),
    (3, 500, '2025-12-15', 'completed'),
    (5, 1000, '2025-12-15', 'cancelled'),
    (7, 10000, '2025-12-15', 'completed'),
    (9, 15000, '2025-12-15', 'pending'),
    (11, 5000, '2025-12-15', 'completed');
    
select * from orders
where status = 'completed';

select * from orders
where total_amount > 5000;

select * from orders limit 5 offset 0;

select * from orders
where status = 'completed' order by total_amount desc;