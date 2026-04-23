create database session3_bt1;
use session3_bt1;

-- sử dụng update nhưng không sử dụng where để xác định nơi cần update thì sẽ dẫn đến việc update toàn bộ dữ liệu toàn bảng 

create table products(
	product_id int primary key,
    product_name varchar(100) not null,
    category varchar(50) not null,
    original_price decimal(18,2) not null
);

insert into products(product_id, product_name, category, original_price)
values
(1, 'iphone15', 'Electronic', 20000000),
(2, 'samsung refrigerator', 'Electronic', 15000000),
(3, 'water spinach', 'Food', 10000),
(4, 'fileres fresh milk 4', 'Food', 28000);

update products
set original_price = original_price * 0.9
where category = 'Electronic';