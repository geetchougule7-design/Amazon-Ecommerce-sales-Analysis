create database Amazon_Ecommerce_project_CLEAN;
Use Amazon_Ecommerce_project_CLEAN;

Create Table Customer(
Customer_ID VARCHAR (150)  PRIMARY KEY,
Customer_NAME VARCHAR (150),
Customer_COUNTRY VARCHAR (150),
Customer_CITY VARCHAR (150),
REGION VARCHAR (150),
Customer_SEGMENT VARCHAR (150),
customer_order_count int,
Customer_TYPE VARCHAR (150));
INSERT INTO Customer
(Customer_ID, Customer_NAME, Customer_COUNTRY,
 Customer_CITY, REGION, Customer_SEGMENT,customer_order_count, Customer_TYPE)
SELECT DISTINCT
Customer_ID, Customer_NAME, Customer_COUNTRY,
 Customer_CITY, REGION, Customer_SEGMENT,customer_order_count, Customer_TYPE
FROM `1`;

Create Table Order_Details(
ORDER_ID VARCHAR (100) PRIMARY KEY,
ORDER_DATE  DATE null,
ORDER_STATUS VARCHAR (100) null,
quantity int,
PAYMENT_STATUS VARCHAR (150),
payment_method varchar(100),
Customer_ID VARCHAR (150),FOREIGN KEY (Customer_ID ) REFERENCES CUSTOMER(Customer_ID ));
INSERT INTO Order_Details
(ORDER_ID, ORDER_DATE, ORDER_STATUS,QUANTITY,PAYMENT_STATUS,PAYMENT_METHOD, Customer_ID)
SELECT DISTINCT
order_id,
order_date,
order_status,
quantity,
PAYMENT_STATUS,
PAYMENT_METHOD,
customer_id
FROM `1`;

Create table Product_Details(
order_id varchar(100) Primary key, foreign key (order_id) References Order_Details(order_id),
Gross_saleS decimal (10,2),
discount_amount decimal (10,2),
Net_Sales decimal (10,2),
product_cost decimal (10,2),
profit  decimal (10,2),
delivery_status varchar(100),
profit_margin_percentage decimal (10,2));
INSERT INTO Product_Details
(ORDER_ID,gross_sales,discount_amount,net_sales,product_cost,profit,delivery_status,profit_margin_percentage)
select distinct
ORDER_ID,
gross_sales,
discount_amount,
net_sales,
product_cost,
profit,
delivery_status,
profit_margin_percentage
from`1`;

select*from customer
limit 10;
select*from order_details
limit 10;
SELECT*from Product_Details
LIMIT 10;
show tables;
select count(*) customer
from customer;
select count(*) order_id
from  ORDER_DETAILS;
SELECT COUNT(*)
FROM ORDER_DETAILS
GROUP BY ORDER_STATUS
HAVING ORDER_STATUS="COMPLETED";
SELECT COUNT(*)
FROM ORDER_DETAILS
GROUP BY ORDER_STATUS
HAVING ORDER_STATUS="PENDING";
 SELECT ORDER_ID
 FROM ORDER_DETAILS
 WHERE ORDER_STATUS="PENDING";
SELECT customer_id
 FROM CUSTOMER
 WHERE Customer_Type="returning";
 select distinct customer_country
 from customer;
 select customer_country,count(o.order_id) as total_order
 from customer c
 join order_details o
 on  c.customer_id= o.customer_id
 group by customer_country
 order by total_order desc
 limit 10;
 select count(*) DELIVERY_STATUS
 from PRODUCT_DETAILS
 where DELIVERY_STATUS = "CANCELLED";
 select P.DELIVERY_STATUS ,O.ORDER_ID
 from PRODUCT_DETAILS P 
 JOIN ORDER_DETAILS O 
 ON O.ORDER_ID= P.ORDER_ID
 where DELIVERY_STATUS = "CANCELLED";
  select count(*) DELIVERY_STATUS
 from PRODUCT_DETAILS
 where DELIVERY_STATUS = "DELAYED";
 select P.DELIVERY_STATUS ,O.ORDER_ID
 from PRODUCT_DETAILS P 
 JOIN ORDER_DETAILS O 
 ON O.ORDER_ID= P.ORDER_ID
 where DELIVERY_STATUS = "Delayed";
 
select count(*) customer_segment
 from customer
 where customer_segment = "VIP";
 select customer_name,customer_city,customer_segment,customer_type
 from customer
 where customer_segment = "VIP";
 select count(*) customer_segment
 from customer
 where customer_segment = "PREMIUM";
 select customer_name,customer_city,customer_segment,customer_type
 from customer
 where customer_segment = "PREMIUM";
 
 select count(*) customer_segment
 from customer
 where customer_segment = "CONSUMER";
 select sum(profit)
 from product_details;
select sum(GROSS_SALES)
 from product_details;
 select max(profit_margin_percentage)
 from product_details; 
 
 SELECT CUSTOMER_ID,customer_order_count
 FROM CUSTOMER
 ORDER BY customer_order_count DESC
 LIMIT 5;
 
 SELECT date_format( O.ORDER_DATE ,'%M %Y') as month_year,
 SUM(p.NET_SALES) as total_sale
 FROM ORDER_DETAILS O 
 INNER JOIN PRODUCT_DETAILS P
 ON O.ORDER_ID= P.ORDER_ID
 GROUP BY  month_year
 ORDER BY total_sale DESC
  limit 5;

SELECT 
 C.region,
 SUM(P.net_SALES)  AS TOTAL_SALES 
 FROM customer C
INNER JOIN ORDER_DETAILS O 
ON C.CUSTOMER_ID= O.CUSTOMER_ID
INNER JOIN PRODUCT_DETAILS P
  ON O.ORDER_ID= P.ORDER_ID
  GROUP BY C.region
  ORDER BY TOTAL_SALES DESC ;
  
 select count(*) payment_status
 from Order_details
 where payment_status="pending";
  
  SELECT c.customer_id, o.payment_status
 FROM CUSTOMER c 
 inner join order_details o 
 on c.customer_id = o.customer_id
 WHERE  o.payment_status="pending";
 
 select count(*) payment_status
 from Order_details
 where payment_status="failed";
 
  SELECT c.customer_id, o.payment_status
 FROM CUSTOMER c 
 inner join order_details o 
 on c.customer_id = o.customer_id
 WHERE  o.payment_status="failed";
 
 select count(*) payment_status
 from Order_details
 where payment_status="refunded";
 
 SELECT c.customer_id, o.payment_status
 FROM CUSTOMER c 
 inner join order_details o 
 on c.customer_id = o.customer_id
 WHERE  o.payment_status="refunded";
 
 SELECT C.CUSTOMER_NAME,O.ORDER_ID, MAX(P.PRODUCT_COST) AS Highest_product_cost
 FROM CUSTOMER C
 INNER JOIN ORDER_DETAILS O 
 ON C.CUSTOMER_ID = O.CUSTOMER_ID
 INNER JOIN product_details P 
 ON O.ORDER_ID = P.order_id
 order by  Highest_product_cost desc
 limit 10;
 select c.region,count( o.payment_method)
 from customer c 
 inner join order_details o
 on c.customer_id = o.customer_id
 group by  c.region ,  o.payment_method
having o.payment_method="cash on delivery";
 
select c.region,count(o.payment_method)
 from customer c 
 inner join order_details o
 on c.customer_id = o.customer_id
 group by  c.region ,  o.payment_method
having o.payment_method="buy now pay later";

create view country_profit as
SELECT
c.customer_country,
 SUM(p.profit) as total_profit
from customer c
inner join order_details o
on c.customer_id = o.customer_id
inner join product_details p
on o.order_id=p.order_id
GROUP BY c.customer_country;

SELECT *
FROM country_profit
order by total_profit DESC
LIMIT 5;


