CREATE database ShopManager;
USE ShopManager ;
CREATE TABLE Categories(
	category_id INT auto_increment primary key,
    category_name varchar(100)
);
create table Products(
	produduct_id int auto_increment primary key, 
    produduct_name varchar(100) not null,
    price decimal (10,2) not null check(peice>0),
    stock int default 1,
    categoryry_id int not null ,
	FOREIGN KEY (category_id) REFERENCES category(category_id)
);
insert into categories(category_name ) values
('DIEN TU ' ),
('THOI TRANG');
insert into Products( produduct_name, price, stock, categoryry_id  ) values
('iphone 15 ', '25000000','10','1'),
('samsungs23 ', '20000000','5','1'),
('ao so mi nam ', '500000','50','2'),
('giay the thao', '1200000','20','2');

UPDATE Products 
SET price = 26000000 
WHERE product_name = 'iPhone 15';

UPDATE Products 
SET stock = stock + 10 
WHERE category_id = 1;

DELETE FROM Products WHERE product_id = 4;

DELETE FROM Products WHERE price < 1000000;
SELECT * FROM Products;

SELECT * FROM Products WHERE stock > 15;

SELECT * FROM Products WHERE price BETWEEN 1000000 AND 25000000;

SELECT * FROM Products WHERE product_name <> 'iPhone 15' AND stock > 0;

SELECT * FROM Products WHERE category_id <> 1 AND price > 500000;