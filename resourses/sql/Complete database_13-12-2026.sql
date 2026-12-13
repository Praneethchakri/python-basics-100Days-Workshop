--Tables creation
--~~~~~~~~~~~~~~~~~~~~
--Customer Managment
--~~~~~~~~~~~~~~~~~~~~
--Customers,
--Addresses

create table Customers 
(
customer_id number primary key ,
customer_name varchar2(250) not null,
email varchar2(100) unique,
phone varchar2(50),
age number check(age >=18),
gender varchar2(25),
city varchar2(150),
country varchar2(200),
customer_status varchar2(20) default 'ACTIVE',
created_at timestamp default current_timestamp
);
commit;

create table Addresses
(
address_id number primary key,
customer_id number not null,
address_type varchar2(100) not null,
street varchar2(100),
city varchar2(150),
state varchar2(100),

pincode varchar2(50),
constraint fk_customer_address
FOREIGN key(customer_id)
REFERENCES customers(customer_id)
);

--~~~~~~~~~~~~~~~~~~~~
--E-Commerce Management
--~~~~~~~~~~~~~~~~~~~~
--Products,
--Categories,
--Orders,
--Order_item,
--Payments


create table categories(
    category_id number primary key,
    category_name varchar2(200) not null,
    parent_category_id number,
    
    constraint fk_parent_category
    foreign key (parent_category_id)
    references categories(category_id)
);

--drop table products;
commit;


create table products(
    product_id number primary key,
    product_name varchar2(250) not null,
    category_id number,
    price number(10,2),
    stock number,
    product_status varchar2(50) default 'Available',
    created_at date default sysdate,
    
    
    constraint fk_product_category
    FOREIGN key (category_id)
    REFERENCES categories(category_id),
    
    constraint chk_product_price check(price  >=0)
);

create table orders(
order_id number primary key,
customer_id number not null,
order_date date default sysdate,
total_amount number(12,2),
order_status varchar2(50),

constraint fk_orders_customers
foreign key (customer_id)
REFERENCES Customers(customer_id));

commit;

create table order_items(
order_items_id number primary key,
order_id number not null,
product_id number not null,
quantity number,
unit_price number(10,2),

constraint fk_items_orders
foreign key (order_id)
REFERENCES orders(order_id),

CONSTRAINT fk_items_products
FOREIGN key (product_id)
REFERENCES products(product_id)
);



create table payments(
payment_id number primary key,
order_id number not null,

payment_date date,
payment_method varchar2(100),
payment_amount number(12,2),
payment_status varchar2(100),

constraint fk_payments_orders
foreign key (order_id)
REFERENCES orders(order_id)
);



--~~~~~~~~~~~~~~~~~~~~~~~~~~
--Employee Management
--~~~~~~~~~~~~~~~~~~~~
--Departments
--Employees


create table Deportments(
deportment_id number primary key,
deportment_name varchar2(250),
location varchar2(200)
);

drop table deportments;
commit;
select * from sys.Deportments;

create table Employee(
employee_id number primary key,
employee_name varchar2(250) not null,
manager_id number,
deportment_id number,
salary number(12,2),
hire_date date,

constraint fk_emp_dept
foreign key (deportment_id)
references Deportments(deportment_id),

constraint fk_emp_mangager
foreign key (manager_id)
references Employee(employee_id)
);


--~~~~~~~~~~~~~~~~~~~~
--Banking Managment
--~~~~~~~~~~~~~~~~~~~~
--Bank_Accounts
--Transactions


create table bank_accounts(
account_id  number primary key,
customer_id number not null,
account_number varchar2(30) unique,
account_type varchar2(50),
balance number(15,2),
account_status varchar2(20),

constraint fk_account_customer
FOREIGN KEY (customer_id)
references Customers(customer_id)
);


create table transactions(
transaction_id number primary key,
account_id number not null,
transaction_type varchar2(20),
amount number(15,2),
transaction_date timestamp,
transaction_status varchar2(20),

constraint fk_tra_account
foreign key (account_id)
references bank_accounts(account_id)
);
commit;
--~~~~~~~~~~~~~~~~~~~~
--AI/GENAI
--~~~~~~~~~~~~~~~~~~~~
--AI_Documents
--AI_Responses

CREATE TABLE AI_DOCUMENTS (
    DOCUMENT_ID NUMBER PRIMARY KEY,
    CUSTOMER_ID NUMBER,
    DOCUMENT_NAME VARCHAR2(200),
    DOCUMENT_CONTENT CLOB,
    DOCUMENT_TYPE VARCHAR2(50),
    DOCUMENT_STATUS VARCHAR2(30),
    CREATED_AT TIMESTAMP DEFAULT CURRENT_TIMESTAMP,

    CONSTRAINT FK_AI_DOC_CUSTOMER
    FOREIGN KEY (CUSTOMER_ID)
    REFERENCES CUSTOMERS(CUSTOMER_ID)
);

CREATE TABLE AI_RESPONSES (
    RESPONSE_ID NUMBER PRIMARY KEY,
    DOCUMENT_ID NUMBER,
    QUESTION VARCHAR2(1000),
    ANSWER CLOB,
    MODEL_NAME VARCHAR2(100),
    TOKEN_COUNT NUMBER,
    RESPONSE_TIME_MS NUMBER,
    CREATED_AT TIMESTAMP DEFAULT CURRENT_TIMESTAMP,

    CONSTRAINT FK_AI_RESPONSE_DOC
    FOREIGN KEY (DOCUMENT_ID)
    REFERENCES AI_DOCUMENTS(DOCUMENT_ID)
);







--select * from customers;
--select * from CATEGORIES;
--select * from products;
--select * from deportments;
--select * from EMPLOYEE;
--select * from addresses;


SELECT TABLE_NAME
FROM USER_TABLES
WHERE TABLE_NAME IN (
    'CUSTOMERS',
    'ADDRESSES',
    'CATEGORIES',
    'PRODUCTS',
    'ORDERS',
    'ORDER_ITEMS',
    'PAYMENTS',
    'DEPORTMENTS',
    'EMPLOYEE',
    'BANK_ACCOUNTS',
    'TRANSACTIONS',
    'AI_DOCUMENTS',
    'AI_RESPONSES'
)
ORDER BY TABLE_NAME;



SELECT 'CUSTOMERS' TABLE_NAME, COUNT(*) TOTAL_ROWS FROM CUSTOMERS
UNION ALL
SELECT 'ADDRESSES', COUNT(*) FROM ADDRESSES
UNION ALL
SELECT 'CATEGORIES', COUNT(*) FROM CATEGORIES
UNION ALL
SELECT 'PRODUCTS', COUNT(*) FROM PRODUCTS
UNION ALL
SELECT 'ORDERS', COUNT(*) FROM ORDERS
UNION ALL
SELECT 'ORDER_ITEMS', COUNT(*) FROM ORDER_ITEMS
UNION ALL
SELECT 'PAYMENTS', COUNT(*) FROM PAYMENTS
UNION ALL
SELECT 'DEPORTMENTS', COUNT(*) FROM DEPORTMENTS
UNION ALL
SELECT 'EMPLOYEE', COUNT(*) FROM EMPLOYEE
UNION ALL
SELECT 'BANK_ACCOUNTS', COUNT(*) FROM BANK_ACCOUNTS
UNION ALL
SELECT 'TRANSACTIONS', COUNT(*) FROM TRANSACTIONS
UNION ALL
SELECT 'AI_DOCUMENTS', COUNT(*) FROM AI_DOCUMENTS
UNION ALL
SELECT 'AI_RESPONSES', COUNT(*) FROM AI_RESPONSES
ORDER BY TABLE_NAME;



INSERT INTO ORDERS
(ORDER_ID, CUSTOMER_ID, ORDER_DATE, TOTAL_AMOUNT, ORDER_STATUS)
VALUES (1001, 1, DATE '2026-12-01', 83000, 'DELIVERED');

INSERT INTO ORDERS
(ORDER_ID, CUSTOMER_ID, ORDER_DATE, TOTAL_AMOUNT, ORDER_STATUS)
VALUES (1002, 2, DATE '2026-12-02', 61500, 'SHIPPED');

INSERT INTO ORDERS
(ORDER_ID, CUSTOMER_ID, ORDER_DATE, TOTAL_AMOUNT, ORDER_STATUS)
VALUES (1003, 3, DATE '2026-12-03', 75000, 'DELIVERED');

INSERT INTO ORDERS
(ORDER_ID, CUSTOMER_ID, ORDER_DATE, TOTAL_AMOUNT, ORDER_STATUS)
VALUES (1004, 4, DATE '2026-12-04', 6000, 'PENDING');

INSERT INTO ORDERS
(ORDER_ID, CUSTOMER_ID, ORDER_DATE, TOTAL_AMOUNT, ORDER_STATUS)
VALUES (1005, 5, DATE '2026-12-05', 63000, 'CONFIRMED');

commit;


INSERT INTO ORDER_ITEMS
(ORDER_ITEMS_ID, ORDER_ID, PRODUCT_ID, QUANTITY, UNIT_PRICE)
VALUES (1, 1001, 101, 1, 80000);

INSERT INTO ORDER_ITEMS
(ORDER_ITEMS_ID, ORDER_ID, PRODUCT_ID, QUANTITY, UNIT_PRICE)
VALUES (2, 1001, 104, 1, 3000);

INSERT INTO ORDER_ITEMS
(ORDER_ITEMS_ID, ORDER_ID, PRODUCT_ID, QUANTITY, UNIT_PRICE)
VALUES (3, 1002, 102, 1, 60000);

INSERT INTO ORDER_ITEMS
(ORDER_ITEMS_ID, ORDER_ID, PRODUCT_ID, QUANTITY, UNIT_PRICE)
VALUES (4, 1002, 105, 1, 1500);

INSERT INTO ORDER_ITEMS
(ORDER_ITEMS_ID, ORDER_ID, PRODUCT_ID, QUANTITY, UNIT_PRICE)
VALUES (5, 1003, 103, 1, 75000);

INSERT INTO ORDER_ITEMS
(ORDER_ITEMS_ID, ORDER_ID, PRODUCT_ID, QUANTITY, UNIT_PRICE)
VALUES (6, 1004, 104, 2, 3000);

INSERT INTO ORDER_ITEMS
(ORDER_ITEMS_ID, ORDER_ID, PRODUCT_ID, QUANTITY, UNIT_PRICE)
VALUES (7, 1005, 102, 1, 60000);

INSERT INTO ORDER_ITEMS
(ORDER_ITEMS_ID, ORDER_ID, PRODUCT_ID, QUANTITY, UNIT_PRICE)
VALUES (8, 1005, 105, 2, 1500);





INSERT INTO PAYMENTS
(PAYMENT_ID, ORDER_ID, PAYMENT_DATE, PAYMENT_METHOD,
 PAYMENT_AMOUNT, PAYMENT_STATUS)
VALUES (1, 1001, DATE '2026-12-01', 'UPI', 83000, 'SUCCESS');

INSERT INTO PAYMENTS
(PAYMENT_ID, ORDER_ID, PAYMENT_DATE, PAYMENT_METHOD,
 PAYMENT_AMOUNT, PAYMENT_STATUS)
VALUES (2, 1002, DATE '2026-12-02', 'CREDIT_CARD', 61500, 'SUCCESS');

INSERT INTO PAYMENTS
(PAYMENT_ID, ORDER_ID, PAYMENT_DATE, PAYMENT_METHOD,
 PAYMENT_AMOUNT, PAYMENT_STATUS)
VALUES (3, 1003, DATE '2026-12-03', 'NET_BANKING', 75000, 'SUCCESS');

INSERT INTO PAYMENTS
(PAYMENT_ID, ORDER_ID, PAYMENT_DATE, PAYMENT_METHOD,
 PAYMENT_AMOUNT, PAYMENT_STATUS)
VALUES (4, 1004, DATE '2026-12-04', 'UPI', 6000, 'PENDING');

INSERT INTO PAYMENTS
(PAYMENT_ID, ORDER_ID, PAYMENT_DATE, PAYMENT_METHOD,
 PAYMENT_AMOUNT, PAYMENT_STATUS)
VALUES (5, 1005, DATE '2026-12-05', 'DEBIT_CARD', 63000, 'SUCCESS');



INSERT INTO BANK_ACCOUNTS
(ACCOUNT_ID, CUSTOMER_ID, ACCOUNT_NUMBER, ACCOUNT_TYPE,
 BALANCE, ACCOUNT_STATUS)
VALUES (1001, 1, 'ACC10001', 'SAVINGS', 75000, 'ACTIVE');

INSERT INTO BANK_ACCOUNTS
(ACCOUNT_ID, CUSTOMER_ID, ACCOUNT_NUMBER, ACCOUNT_TYPE,
 BALANCE, ACCOUNT_STATUS)
VALUES (1002, 2, 'ACC10002', 'CURRENT', 125000, 'ACTIVE');

INSERT INTO BANK_ACCOUNTS
(ACCOUNT_ID, CUSTOMER_ID, ACCOUNT_NUMBER, ACCOUNT_TYPE,
 BALANCE, ACCOUNT_STATUS)
VALUES (1003, 3, 'ACC10003', 'SAVINGS', 50000, 'ACTIVE');

INSERT INTO BANK_ACCOUNTS
(ACCOUNT_ID, CUSTOMER_ID, ACCOUNT_NUMBER, ACCOUNT_TYPE,
 BALANCE, ACCOUNT_STATUS)
VALUES (1004, 4, 'ACC10004', 'SAVINGS', 10000, 'INACTIVE');

INSERT INTO BANK_ACCOUNTS
(ACCOUNT_ID, CUSTOMER_ID, ACCOUNT_NUMBER, ACCOUNT_TYPE,
 BALANCE, ACCOUNT_STATUS)
VALUES (1005, 5, 'ACC10005', 'CURRENT', 250000, 'ACTIVE');



INSERT INTO TRANSACTIONS
(TRANSACTION_ID, ACCOUNT_ID, TRANSACTION_TYPE, AMOUNT,
 TRANSACTION_DATE, TRANSACTION_STATUS)
VALUES (1, 1001, 'CREDIT', 10000,
 TIMESTAMP '2026-12-01 10:00:00', 'SUCCESS');

INSERT INTO TRANSACTIONS
VALUES (2, 1001, 'DEBIT', 2500,
 TIMESTAMP '2026-12-02 11:00:00', 'SUCCESS');

INSERT INTO TRANSACTIONS
VALUES (3, 1001, 'DEBIT', 5000,
 TIMESTAMP '2026-12-03 12:00:00', 'FAILED');

INSERT INTO TRANSACTIONS
VALUES (4, 1002, 'CREDIT', 20000,
 TIMESTAMP '2026-12-01 09:00:00', 'SUCCESS');

INSERT INTO TRANSACTIONS
VALUES (5, 1002, 'DEBIT', 3000,
 TIMESTAMP '2026-12-04 14:00:00', 'SUCCESS');

INSERT INTO TRANSACTIONS
VALUES (6, 1003, 'CREDIT', 15000,
 TIMESTAMP '2026-12-05 15:00:00', 'SUCCESS');

INSERT INTO TRANSACTIONS
VALUES (7, 1003, 'DEBIT', 15000,
 TIMESTAMP '2026-12-06 16:00:00', 'SUCCESS');
 
 
 
 INSERT INTO AI_DOCUMENTS
(DOCUMENT_ID, CUSTOMER_ID, DOCUMENT_NAME, DOCUMENT_CONTENT,
 DOCUMENT_TYPE, DOCUMENT_STATUS)
VALUES
(501, 1, 'Java Interview Guide',
 'Java, Spring Boot, Microservices and JVM concepts',
 'PDF', 'PROCESSED');

INSERT INTO AI_DOCUMENTS
VALUES
(502, 2, 'Banking Transactions',
 'Banking payments, transfers and AML monitoring',
 'PDF', 'PROCESSED', SYSTIMESTAMP);

INSERT INTO AI_DOCUMENTS
VALUES
(503, 3, 'Machine Learning Notes',
 'Supervised learning, classification and regression',
 'DOCX', 'PENDING', SYSTIMESTAMP);

INSERT INTO AI_DOCUMENTS
VALUES
(504, 1, 'Spring Boot Guide',
 'Spring Boot REST APIs and microservices',
 'PDF', 'PROCESSED', SYSTIMESTAMP);

INSERT INTO AI_DOCUMENTS
VALUES
(505, 5, 'RAG Architecture',
 'Embeddings, vector search and retrieval augmented generation',
 'PDF', 'PROCESSED', SYSTIMESTAMP);

COMMIT;

INSERT INTO TRANSACTIONS
VALUES (8, 1005, 'CREDIT', 50000,
 TIMESTAMP '2026-12-07 17:00:00', 'SUCCESS');

INSERT INTO TRANSACTIONS
VALUES (9, 1005, 'DEBIT', 10000,
 TIMESTAMP '2026-12-08 18:00:00', 'SUCCESS');

INSERT INTO TRANSACTIONS
VALUES (10, 1005, 'DEBIT', 10000,
 TIMESTAMP '2026-12-08 19:00:00', 'FAILED');
 
 
 
 INSERT INTO AI_RESPONSES
VALUES
(10001, 501, 'Explain Java Streams',
 'Streams process collections declaratively',
 'GPT-4.1', 500, 1200, SYSTIMESTAMP);

INSERT INTO AI_RESPONSES
VALUES
(10002, 501, 'Explain Spring Boot',
 'Spring Boot simplifies application development',
 'GPT-4.1', 700, 1500, SYSTIMESTAMP);

INSERT INTO AI_RESPONSES
VALUES
(10003, 502, 'What is AML?',
 'Anti Money Laundering detects suspicious activity',
 'GPT-4.1', 900, 2100, SYSTIMESTAMP);

INSERT INTO AI_RESPONSES
VALUES
(10004, 503, 'Explain regression',
 'Regression predicts continuous numerical values',
 'GEMINI', 400, 900, SYSTIMESTAMP);

INSERT INTO AI_RESPONSES
VALUES
(10005, 504, 'What is REST?',
 'REST is an architectural style for APIs',
 'GPT-4.1', 300, 800, SYSTIMESTAMP);

INSERT INTO AI_RESPONSES
VALUES
(10006, 505, 'Explain RAG',
 'RAG combines retrieval with language generation',
 'CLAUDE', 1200, 2500, SYSTIMESTAMP);

INSERT INTO AI_RESPONSES
VALUES
(10007, 505, 'Explain embeddings',
 'Embeddings represent data as numerical vectors',
 'CLAUDE', 600, 1800, SYSTIMESTAMP);

COMMIT;


-- 13-12-2026 - SQL Practice

--Product & Order Releationship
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






