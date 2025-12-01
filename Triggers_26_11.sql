use 46rdb;
create table prodect(pid int primary key,
stock int);

create table order_details(oid int primary key,
quantity int,
pid int,
foreign key(pid) references prodect(pid));
insert into prodect values(1,100);
insert into prodect values(2,200);
insert into prodect values(3,50);
insert into prodect values(4,150);
select * from prodect;
insert into order_details values(1,50,1);
insert into order_details values(2,50,1);
insert into order_details values(3,70,2);
insert into order_details values(4,50,2);
insert into order_details values(5,40,3);
insert into order_details values(6,30,4);
select * from order_details;

delimiter //
create trigger restore_prodect
after update on order_details
for each row
begin 
update prodect
set stock=stock+old.quantity-new.quantity
where pid=new.pid;
end //
delimiter ;
update order_details
set quantity=20
where oid=4;
update order_details
set quantity=15
where oid=3;

