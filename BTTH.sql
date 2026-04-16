CREATE DATABASE products_manage;
USE products_manage;
CREATE TABLE products(
	prId varchar(10) PRIMARY KEY ,
    prName varchar(50) not null,
    prSize varchar(10) not null,
    prPrice decimal(18,2) not null check(prPrice>=0) 
);
insert into products(prId,prName,prSize,prPrice) 
value ('P01', 'Áo sơ mi trắng', 'L', 250000),
('P02', 'Quần Jean xanh', 'M', 450000),
('P03', 'Áo thun Basic', 'XL', 150000);
-- ('P04', 'Áo hoodie', NULL, -200000);
update products
set prPrice = 400000 where prId='P02';
update products
set  prPrice = prPrice*1.1;
delete from products where prId='P03';
select * from products;
select prName, prPrice from products;
select * from products where prPrice > 300000;