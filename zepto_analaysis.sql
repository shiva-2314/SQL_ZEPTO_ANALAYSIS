create table zepto( sku_id serial primary key,
Category VARCHAR(100),
name VARCHAR(100),
mrp NUMERIC(8,2),
Discount_Percetage NUMERIC(5,2),
AvailableQuantity INTEGER, 
Discount_selling_price NUMERIC(8,2),
Weight_In_Grams INTEGER,
Out_of_stock boolean,
quantity INTEGER );
--Sample Data
select * from zepto
limit 100;
--Check Null Values
select * from zepto where
name is null 
or 
category is null
or 
mrp is null
or 
discount_percetage is null
or 
availablequantity is null
or 
discount_selling_price is null
or 
weight_in_grams is null
or 
out_of_stock is null
or 
quantity is null;
--Diffrent Product Categories
select distinct category
from zepto 
order by category
-- check products that are in sstock
select out_of_stock ,count(sku_id)
from zepto
group by out_of_stock;
--produvt name that appear multiple times
select name,count(sku_id)
from zepto 
group by name 
having count(sku_id)>1
order by count(sku_id) desc;
--covert paise into ruppes
update zepto 
set mrp=mrp/100.0,
discount_selling_price=discount_selling_price/100.0

select * from zepto
--data cleaning for the product whose mrp is zero
select * from zepto 
where mrp=0 or discount_selling_price=0
--deleting row where mrp or discounslling_price is zero
delete from zepto 
where mrp=0 or discount_selling_price=0

--Q1 select top 10 best value product based on the discount percentage 
select distinct name, mrp, discount_percetage
from zepto  
order by discount_percetage desc
limit(10);

--Q2 products with high mrp but out of stock

select distinct name,mrp 
from zepto
where out_of_stock = true and mrp>300
order by mrp desc;

--Q3 find total revenue fpor each category
select category ,
sum (discount_selling_price * availablequantity) as total_revenue
from zepto 
group by category 
order by total_revenue;
--Q4 find all the product where mrp is greater than 500 and discount is less than 10 percent
select distinct name ,mrp , discount_percetage
from zepto 
where mrp>500 and  discount_percetage <10
order by mrp desc, discount_percetage desc;

--Q5 find the price  per gram for pruduct whos whas weight 100 gram or over 100 gram
select distinct name, discount_selling_price,weight_in_grams,
round((discount_selling_price/weight_in_grams),2) as price_per_gram
from zepto
where weight_in_grams>=100
order by price_per_gram;

--Q6 GROUP THE PRODUCT WEIGHT INTO CATEGORIES LIKE LOW,MEIUM ,BULK
select distinct name,weight_in_grams,
case when weight_in_grams<1000 then 'low'
     when weight_in_grams <5000 then 'medium'
else 'bulk'
end as weight_category 
from zepto 
order by weight_in_grams desc;
--Q7 total weight in invemtory per category
select distinct category,
sum(weight_in_grams*availablequantity) as total_weight
from zepto
group by category
order by total_weight desc;
