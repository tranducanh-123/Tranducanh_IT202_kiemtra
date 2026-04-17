create database shopmangers;
use shopmangers;
create table categories(
categoryID int primary key  auto_increment,
categoryName varchar(50) not null
);
create table products(
productID int auto_increment ,
productName varchar(50),
price decimal check(price>=0),
stock int ,
categoryID int,
primary key (productID),
foreign key(categoryID) references categories(categoryID)
);


insert into  categories(categoryName)
values
('Dien Tu'),
('ThoiTrang');
insert into products(productName,price,stock,categoryID)
values 
('iPhone 15' , 25000000, 10, 1),
('Samsung S23 ' ,20000000 , 5  ,1),
('iPhone 15' , 500000 , 50  ,2),
('iPhone 15' , 1200000 , 20  ,2);

set SQL_SAFE_UPDATES=0;
update products set productName= 26000000
where productName='iPhone 15';

update products set stock=stock +10;

delete from products
where productID=4;

delete from products
where price<1000000;

select * from products ;

select *from products
where stock >15;

select * from products
where price >1000000 and price <25000000;

select * from products
where productName<> 'iphone 15' and stock >0;
select * from products
where productID<>1 and price>500000


