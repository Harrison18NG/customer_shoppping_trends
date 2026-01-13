SELECT * FROM data_trend.shopping_trends_updated;
SELECT
    count(distinct`Customer ID`) as total_customers
FROM data_trend.shopping_trends_updated;
-- We have total of 3900 customers

-- Should the store stock more male or female clothing?
--  (What % of customers are male vs. female?)
with data as(
SELECT
    Gender,
  count(distinct`Customer ID`) as total_customers
 FROM data_trend.shopping_trends_updated
 GROUP by 1
 )
  SELECT
       sum(total_customers) as total_customers,
   round(100* (sum(case when Gender = 'Female' then total_customers else 0 end)/ sum(total_customers)), 2) as pct_female,
   round(100* (sum(case when Gender = 'Male' then total_customers else 0 end)/ sum(total_customers)), 2) as pct_male
   
   -- 32% is female , 68% is male
   
from data
;

  -- What seasons are represented in the data?   
SELECT distinct Season FROM data_trend.shopping_trends_updated;
-- 'Winter'
-- 'Spring'
-- 'Summer'
-- 'Fall'

-- What are the most purchased categories and items by season?
  SELECT 
     `Item Purchased`,
     count(`Customer ID`) as count_of_items
  FROM data_trend.shopping_trends_updated
  where Season = 'Summer'
  Group by 1
  order by 2 desc;
  
  -- Fall: Jacket (54), Hat(50), Handbag (48)
  -- Winter: Sunglasses (52), Pants (51), Shirt (50)
  -- Spring: Sweater (52), Shorts (47), Blouse (46)
  -- Summer: Pants (50), Dress (47), Jewelry (47)

-- What are the most popular item colors by season?
-- (Color preference can affect buying decisions.)

SELECT 
  Color,
  count(`Customer ID`) as color_of_items
FROM data_trend.shopping_trends_updated
Where Season = 'Summer'
Group by 1
order by 2 desc;

-- In Fall, customers prefer 'Magenta' (50), 'Yellow' (50), and 'Olive' (47)
-- In Winter, customers prefer 'Green' (50), 'Yellow' (46), and 'Peach' and 'Pink' (45)
-- In Spring, customers prefer 'Olive' (52), 'Gray' (48), and 'Teal' (46)
-- In Summer, customer prefer 'Silver' (59), 'Teal' (49), and 'Blue' (46)

-- Should stocking strategies vary by store location?
-- Step one most popular location
Select 
  Location,
  count(`Customer ID`) as counts_of_items
  FROM data_trend.shopping_trends_updated
Group by 1
order by 2 desc
;
-- 'Kentucky' (79), 'Kansas' (63), and 'Montana' (96) 

Select 
  `Item Purchased`,
  count(`Customer ID`) as counts_of_items
  FROM data_trend.shopping_trends_updated
  Where Location = 'Montana'
  and Season = 'Winter'
Group by 1
order by 2 desc
;

-- In Winter in Kentucky, most popular items are Jewelry, Shirt, and Handbag
-- In Winter in Montana, most popular items are Coat, Sweater and Hat. Therefore, a different stocking strategy should be applied for each store location.


-- Which locations are top-performing in terms of customer experience?
Select 
  Location,
 round(avg(`Review Rating`),2) as avg_ratings
  FROM data_trend.shopping_trends_updated
  
Group by 1
order by 2 desc
;

-- Location such as Texas and Wiscoonsin have ratings above 3.88 and hence other loocations can learn from 
-- process in those locations

-- Does having more than 10 previous purchases correlate with higher total spend?
Select 
  case when `Previous Purchases` >= 10 then 'more than ten'
  else 'less than 10'
  end as previous_purchases_status,
 round(sum(`Purchase Amount (USD)`),2) as total_purchases_amount
  FROM data_trend.shopping_trends_updated
  
Group by 1
order by 2 desc
;

-- Yes, customers who made higher number of purchases previously, maintain the trend oof higher purchases when they return
-- They would be a good segment to target with any campaigns.
