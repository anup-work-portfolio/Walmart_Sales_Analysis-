select * from walmart_clean_data;
      
-- Q.1 What are the different payment methods, and how many transactions and items were sold with each method? --
select payment_method,
	  count(*) as total_transaction,
      sum(quantity) as item_qty
      from walmart_clean_data
	  group by payment_method;

-- Q.2 Which category received the highest average rating in each branch? --
select 
	branch,
    category,
    AVG(rating) as avg_rating
from walmart_clean_data
GROUP BY branch, category
ORDER BY branch, avg_rating DESC;

-- Q.3 : What is the busiest day of the week for each branch based on transaction volume? --
SELECT branch, day_of_week, total_transactions
FROM (
    SELECT
        branch,
        DAYNAME(STR_TO_DATE(date, '%d/%m/%Y')) AS day_of_week,
        COUNT(*) AS total_transactions,
        RANK() OVER (PARTITION BY branch ORDER BY COUNT(*) DESC) AS rank_num
    FROM walmart_clean_data
    GROUP BY branch, day_of_week
) AS ranked_data
WHERE rank_num = 1
ORDER BY total_transactions DESC;

-- Q.4 How many items were sold through each payment method?--
select payment_method,
      sum(quantity) as item_qty
      from walmart_clean_data
	  group by payment_method;
      
-- Q.5 What are the average, minimum, and maximum ratings for each category in each city? --
SELECT 
city,
category,
min(rating) as min_rating,
avg(rating) as avg_rating,
max(rating) as max_rating
FROM walmart_clean_data
group by city, category;

-- Q.6 What is the total profit for each category, ranked from highest to lowest? --
SELECT 
category,
sum(total) as total_revenue,
sum(total* profit_margin) as profit
from walmart_clean_data
group by category;

-- Q.7  What is the most frequently used payment method in each branch? -- 
SELECT 
    branch,
    payment_method,
    COUNT(*) AS total_transaction,
    RANK() OVER(PARTITION BY branch ORDER BY COUNT(*) DESC) as rank_
    
FROM walmart_clean_data
GROUP BY branch, payment_method

-- Q.8 How many transactions occur in each shift (Morning, Afternoon, Evening) across branches?--
SELECT
    branch,
    CASE 
        WHEN HOUR(time) < 12 THEN 'Morning'
        WHEN HOUR(time) BETWEEN 12 AND 17 THEN 'Afternoon'
        ELSE 'Evening'
    END AS day_time,
    COUNT(*) AS total_transactions
FROM walmart_clean_data
GROUP BY 
    branch,
    CASE 
        WHEN HOUR(time) < 12 THEN 'Morning'
        WHEN HOUR(time) BETWEEN 12 AND 17 THEN 'Afternoon'
        ELSE 'Evening'
    END
 ORDER BY branch, day_time;



