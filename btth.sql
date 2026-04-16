create database shop;
use shop;

create table products (
    productId varchar(10) primary key,
    productName varchar(255),
    size varchar(10),
    price decimal(10,2)
);

insert into products (productId, productName, size, price)
values 
('p01', 'áo sơ mi trắng', 'l', 250000),
('p02', 'quần jean xanh', 'm', 450000),
('p03', 'áo thun basic', 'xl', 150000),
('p04', 'áo hoodie', null, -200000);

update products
set price = 400000
where productId = 'p02';

set sql_safe_updates = 1; -- chay 0 roi chay update, xog 1 de day tiep
update products
set price = price * 1.1;

delete from products
where productId = 'p03';

select * from products;