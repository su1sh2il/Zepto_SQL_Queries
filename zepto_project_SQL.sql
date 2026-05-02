use zepto;

-- sample data
select *
from zepto_analysis
limit 10;

-- null data
select * 
from zepto_analysis
where name is null
or
Category is null
or
mrp is null
or
discountPercent is null
or
availableQuantity is null
or
discountedSellingPrice is null
or
weightInGms is null
or
outOfStock is null
or
quantity is null;

-- different proct category
select distinct Category
from zepto_analysis;

-- product in stock vs out of stock
select count(Category), outOfStock
from zepto_analysis
group by outOfStock;

-- Product name present multipls time
select name, count(Category) as 'number of category'
from zepto_analysis
group by name
having count(category)>1;

-- Data Cleaning
-- check product price = 0
select *
from zepto_analysis
where mrp = 0;

delete from zepto_analysis
where mrp = 0
limit 3728;

-- convert paise to rupees
update zepto_analysis
set mrp = mrp/100
limit 3728;

-- 1- Find the top 10 best value products based on the dicount percentage
Select distinct name, discountPercent
from zepto_analysis
order by discountPercent desc
limit 10;

-- 2-What are the product with high mrp but out of stock
select name, max(mrp) as 'high mrp', outOfStock
from zepto_analysis
where outOfStock = 'TRUE' and mrp > 300
group by name
order by max(mrp) desc;

-- 3-Calculated Estimated revenue for each category
select Category,
sum(discountedSellingPrice * availableQuantity) as Total_Revenue
from zepto_analysis
group by Category
order by Total_Revenue;

-- 4-Find all products where mrp is greater than rs500 and discount is less than 10%

select name, mrp, discountPercent
from zepto_analysis
where mrp > 500 And discountPercent < 10
group by name, mrp, discountPercent
order by mrp desc;

-- 5-Identify the top five categories offering the highest average discount percentage
select Category, round(avg(discountPercent),2) as avgdiscount
from zepto_analysis
group by Category
order by avgdiscount desc
limit 5;
-- 6-Find the price per gram for product above 100g and sort by best value
select name, sum(discountedSellingPrice/weightInGms) as PricePrGm
from zepto_analysis
where weightInGms >= 100
group by name
order by PricePrGm;

-- 7-Group the product into category like Low, Medium, Bulk
select distinct name, weightInGms,
case 
    when weightInGms < 1000 then 'Low'
    when weightInGms < 5000 then 'Medium'
    else 'Bulk'
    end as Weight_category
from zepto_analysis;
   
-- 8-What is the total inventory weight per category
select Category, sum(weightInGms*availableQuantity) as inventoryWeight
from zepto_analysis
group by Category
order by inventoryWeight;
