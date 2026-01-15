use products;

alter table product
add sold_quantity int;

insert into product(product_name, price, stock, status, sold_quantity)
value
	('thuc pham', 500000, 15, 'active', 1000),
	('hoa pham', 400000, 10, 'active', 200),
    ('nhu yeu pham', 300000, 15, 'active', 400),
    ('rau sach', 550000, 120, 'active', 250),
    ('thuc pham', 50000, 13, 'active', 1100),
    ('hai san', 100000, 19, 'active', 1200),
    ('thuc pham', 300000, 20, 'active', 900),
    ('nong san', 900000, 22, 'active', 100),
    ('thuc pham', 400000, 15, 'active', 800),
    ('thuc pham', 600000, 35, 'active', 250),
    ('thuc pham', 500000, 15, 'active', 400);
    
select * from product
order by sold_quantity desc limit 10 offset 0;

select * from product
order by sold_quantity desc limit 5 offset 10;

select * from product
where price > 300000 order by sold_quantity desc;