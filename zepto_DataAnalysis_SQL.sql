drop table if exists zepto;

create table zepto(
sku_id SERIAL PRIMARY KEY, --Created primary key for each rows in the table.
category VARCHAR(120),
name VARCHAR(150) NOT NULL,
mrp NUMERIC(8,2),
discountPercent NUMERIC(5,2),
availableQuantity INTEGER,
discountedSellingPrice NUMERIC(8,2),
weightInGm INTEGER,
outOfStock BOOLEAN,
quantity INTEGER
);

--Data Exploration

--Count of rows
select count(*) FROM zepto;

--Sample data
SELECT * FROM zepto 
LIMIT 10;

--Check whether or not a Null Values.
SELECT * from zepto
WHERE name IS NULL
OR
category IS NULL
OR
mrp IS NULL
OR
discountpercent IS NULL
OR
availablequantity IS NULL
OR
discountingsellingprice IS NULL
OR
weightingm IS NULL
OR
outofstock IS NULL
OR
quantity IS NULL;

--Different product categories.
SELECT DISTINCT category
FROM zepto
ORDER BY category;

--Product in stock.vs out of stock.
SELECT outOfStock, COUNT(sku_id)
FROM zepto
GROUP BY outOfStock;

--Product names present multiple times.
SELECT name, COUNT(sku_id) as "Number of SKUs"
FROM zepto 
GROUP BY name
HAVING count(sku_id) > 1
ORDER BY count(sku_id) desc;

--Data Cleaning

--Product with price= 0
SELECT * FROM zepto
WHERE mrp = 0 OR discountedSellingPrice = 0

DELETE FROM zepto
WHERE mrp =  0;

--Covert paise into rupees
UPDATE zepto
SET mrp = mrp/100.0,
discountedSellingPrice = discountedSellingPrice/100.0;

SELECT mrp, discountedSellingPrice FROM zepto

--UNCOVERing Some Buisness Questions in zepto data.
--Q1. Find the top 10 best-value products based on the discount percentage.
SELECT DISTINCT name, mrp, discountPercent
FROM zepto 
ORDER BY discountPercent DESC
LIMIT 10;

--Q2. What are the Products with High MRP but Out of Stock.
SELECT DISTINCT  name,mrp 
FROM zepto
WHERE outOfStock = TRUE AND mrp > 300
ORDER BY mrp DESC;

--Q3. Calculate Estimated Revenue for each category.
SELECT category ,
SUM(discountedSellingPrice * availableQuantity) AS total_revenue
FROM zepto
GROUP BY category
ORDER BY total_revenue DESC;



--Q4. Find all products where MRP is greater than 500 and discount is less than 10%.
SELECT DISTINCT name, mrp, discountPercent
FROM zepto
WHERE mrp > 500 and discountPercent < 10
ORDER BY mrp DESC, discountPercent DESC;

--Q5. Identify the top 5 categories offering the highest average discount percentage.
SELECT DISTINCT category, 
ROUND(AVG(discountPercent),2) AS avg_discount
FROM zepto
GROUP BY category
ORDER BY avg_discount DESC
Limit 5;


--Q6. Find the price per gram for products above 100g and sort by best value.
SELECT DISTINCT name, weightInGm, discountedSellingPrice,
ROUND(discountedSellingPrice/weightInGm,2) AS price_per_gram
FROM zepto
WHERE weightInGm >= 100
ORDER BY price_per_gram;


--07. Group the products into categories like Low, Medium, Bulk
SELECT DISTINCT name, weightInGm,
CASE WHEN weightInGm < 1000 THEN 'L0W'
     WHEN weightInGm < 5000 THEN 'MEDIUM'
	 ELSE 'Bulk'
	 END AS weight_category
FROM zepto;	 
	 
	 
--Q8. What is the Total Inventory Weight Per Category.
SELECT category,
SUM(weightInGm * availableQuantity) AS total_weight
FROM zepto
GROUP BY category
ORDER BY total_weight;
