select * from products
order by price desc;

select * from products
order by price asc
fetch first 1 rows only;



--Product & Order Releation ship
select * from customers;
select * from Categories;
select * from orders;
select * from products;
select * from order_items;



select oi.order_id ,oi.product_id,p.product_name,c.customer_name,o.order_status from order_items oi
inner join products p
on
oi.product_id = p.product_id
inner join orders o
on
oi.order_id = o.order_id
inner join customers c
on
c.customer_id = o.customer_id
group by oi.order_id, oi.product_id , p.product_name,c.customer_name,o.order_status, c.customer_name;


select * from bank_accounts;
select * from transactions;

select * from deportments;
select * from employee;



