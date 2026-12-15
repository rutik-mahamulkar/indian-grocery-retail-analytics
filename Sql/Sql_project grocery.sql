-- =========================================
-- project: grocery sales analytics
-- tool: mysql workbench
-- purpose: analyze grocery sales, customers,
-- products, stores and business performance
-- =========================================
-- 1. data understanding
-- 2. data cleaning
-- 3. exploratory data analysis (eda)
-- 4. sales analysis
-- 5. customer analysis
-- 6. product analysis
-- 7. city and store analysis
-- 8. business insights
-- 9. Business Recommendations
-- =========================================
-- 1. data understanding
-- ============================================
use retail_analytics;

describe cleaned_grocery_data;

-- Q1. Data Understanding: Find the total number of records in the grocery sales dataset.
-- Business Purpose: Understand the size of the dataset before starting the analysis.
select count(*) as Total_records
from cleaned_grocery_data;

-- Q2. Data Understanding: Find the total number of unique customers.
-- Business Purpose: Understand how many distinct customers are represented in the dataset.
select count(distinct Customer_ID) as unique_customer
from cleaned_grocery_data;

-- Q3. Data Understanding: Find the total number of unique cities.
-- Business Purpose: Understand the geographical coverage of our grocery sales dataset.
select count(distinct city)  as city 
from cleaned_grocery_data;

-- Q4. Data Understanding: Find the total number of unique product categories.
-- Business Purpose: Understand the variety of product categories available in the grocery business.
select count(distinct Category) as Total_category
from cleaned_grocery_data;

-- Q5. Data Understanding: Find the total number of unique stores.
-- Business Purpose: Understand how many different store locations are represented in the dataset.
select count(distinct Store_ID) as Total_stores
from cleaned_grocery_data;

-- Q6. Data Understanding: Find the total number of unique brands.
-- Business Purpose: Understand the brand variety available across our grocery sales.
select count(distinct Brand) as total_brands
from cleaned_grocery_data;

-- Q7. Data Understanding: Identify the unique payment methods.
-- Business Purpose: Understand the different payment methods customers use for purchases.
select distinct Payment_Method
from cleaned_grocery_data;

-- Q8. Data Understanding: Find the minimum and maximum quantity purchased.
-- Business Purpose: Understand the range of quantities recorded in the grocery sales dataset.
select max(quantity) as maximum_quantity,
min(quantity) as minimum_quantity
from cleaned_grocery_data
; 

-- ===========================================
-- 2.Data cleaning
-- ============================================
-- Q1. Data Cleaning: Check missing values in important columns.
-- Business Purpose: Identify incomplete records that may affect sales analysis.
-- Customer_ID,Product_Name,Category,Quantity,Unit_Price_INR,Total_Amount_INR

select 
sum(case when Customer_ID is null then 1 else 0 end)as null_Customer_ID,
sum(case when Product_Name is null then 1 else 0 end)as null_Product_Name,
sum(case when Category is null then 1 else 0 end)as null_Category,
sum(case when Quantity is null then 1 else 0 end)as null_Quantity,
sum(case when Unit_Price_INR is null then 1 else 0 end)as null_Unit_Price_INR,
sum(case when Total_Amount_INR is null then 1 else 0 end) as null_Total_Amount_INR
from cleaned_grocery_data;

-- Q2. Data Cleaning: Check repeated transaction IDs.
-- Business Purpose: Identify duplicate records that may cause inaccurate sales analysis.
select
    transaction_id,
    count(*) as duplicate_count
from cleaned_grocery_data
group by transaction_id
having count(*) > 1;

-- Q3. Data Cleaning: Identify invalid quantities.
-- Business Purpose: Detect records with zero or negative quantities that may affect sales analysis.
select * 
from cleaned_grocery_data
where quantity <=0;

-- Q4. Data Cleaning: Identify invalid unit prices.
-- Business Purpose: Detect zero or negative prices that may affect revenue calculations.
select * 
from cleaned_grocery_data
where Unit_Price_INR <=0;

-- Q5. Data Cleaning: Identify invalid total sales amounts.
-- Business Purpose: Investigate zero or negative sales values that may affect revenue analysis.
select * 
from cleaned_grocery_data
where Total_Amount_INR <=0;

-- Q6. Data Cleaning: Validate total amount calculations.
-- Business Purpose: Identify records where total amount does not match quantity multiplied by unit price.
select *
from cleaned_grocery_data
where round(total_amount_inr, 2) <>
      round(gross_revenue - discount_amount, 2);
      
-- q7. data cleaning: check city name consistency.
-- business purpose: identify inconsistent city names that may affect geographical analysis.
select distinct 
city
from cleaned_grocery_data;

-- q8. data cleaning: check extra spaces in city names.
-- business purpose: identify formatting issues in city names.
select *
from cleaned_grocery_data
where city <> trim(city);


-- ===========================================
-- 3. exploratory data analysis (eda)
-- ===========================================
-- Q1. EDA: Calculate the average transaction amount.
-- Business Purpose: Understand the average amount customers spend per transaction.
select avg(Total_Amount_INR) as avg_spend 
from cleaned_grocery_data;

-- Q2. EDA: Calculate the total revenue generated from all grocery sales.
-- Business Purpose: Understand the overall revenue generated by the grocery business.
select sum(total_amount_inr) as total_revenue
from cleaned_grocery_data;

-- Q3. EDA: Find the highest transaction amount recorded in the dataset.
-- Business Purpose: Identify the largest single transaction to understand high-value purchases.
select max(total_amount_inr) as maximum_total
from cleaned_grocery_data;

-- Q4. EDA: Find the lowest transaction amount recorded in the dataset.
-- Business Purpose: Identify the smallest recorded transaction to understand low-value purchases.
select min(total_amount_inr) as minimum_total
from cleaned_grocery_data;

-- Q5. EDA: Find the total number of transactions.
-- Business Purpose: Understand how many purchase transactions were recorded in the dataset.
select count(transaction_id) as total_transactions 
from cleaned_grocery_data;

-- Q6. EDA: Calculate the average quantity purchased per transaction.
-- Business Purpose: Understand how many units customers purchase on average in a transaction.
select avg(quantity) as avg_quantity
from cleaned_grocery_data;

-- Q7. EDA: Calculate the total quantity of products sold.
-- Business Purpose: Understand the total volume of products sold across all recorded transactions.
select sum(quantity) as total_products_sold
from cleaned_grocery_data;

-- Q8. EDA: Calculate the total discount amount given to customers.
-- Business Purpose: Understand how much revenue the business sacrificed through discounts.
select sum(discount_amount) as discount
from cleaned_grocery_data;

-- Q9. EDA: Count the total number of digital transactions.
-- Business Purpose: Understand how many transactions were made through digital payment or digital channels.
select
    sum(case when is_digital = 1 then 1 else 0 end) as digital_transactions,
    sum(case when is_digital = 0 then 1 else 0 end) as non_digital_transactions
from cleaned_grocery_data;

-- Q10. EDA: Calculate the percentage of digital transactions.
-- Business Purpose: Measure the proportion of transactions made through digital channels to understand digital payment adoption.
select
    round(
        sum(case when is_digital = 1 then 1 else 0 end) * 100.0
        / count(*), 2
    ) as digital_transaction_percentage
from cleaned_grocery_data;

-- ===========================================
-- 4. SALES ANALYSIS
-- ===========================================
-- Q1. Sales Analysis: Calculate total revenue for each month.
-- Business Purpose: Analyze monthly sales performance to identify
-- high-performing and low-performing months.
select
    month(date) as month_number,																
    monthname(date) as month_name,
    sum(total_amount_inr) as total_revenue
from cleaned_grocery_data
group by month(date), monthname(date)
order by month(date);	
																					
-- Q2. Sales Analysis: Calculate total revenue for each year.
-- Business Purpose: Compare yearly revenue to understand the
-- overall sales growth or decline across different years.
select 
year(date) as Yearly_revenue ,
sum(total_amount_inr) as total_revenue
from cleaned_grocery_data
group by year(date) 
order by Yearly_revenue;

-- Q3. Sales Analysis: Identify the month with the highest total revenue.
-- Business Purpose: Identify the strongest sales month to understand
-- when the business generates the most revenue.
select 
month(date) as month_number,																
    monthname(date) as month_name,
    sum(total_amount_inr) as total_revenue
from cleaned_grocery_data
group by month(date), monthname(date)
order by total_revenue desc limit 1;

-- Q4. Sales Analysis: Calculate the average revenue generated per month.
-- Business Purpose: Understand the average monthly sales performance
-- to establish a baseline for comparing stronger and weaker months.
select avg(monthly_revenue) as average_monthly_revenue
from (
    select
        year(date) as sales_year,
        month(date) as month_number,
        sum(total_amount_inr) as monthly_revenue
    from cleaned_grocery_data
    group by year(date), month(date)
) as monthly_data;

-- Q5. Sales Analysis: Calculate total revenue for each day.
-- Business Purpose: Analyze daily sales performance to identify
-- high-sales and low-sales days.
select
    date,
    sum(total_amount_inr) as daily_revenue
from cleaned_grocery_data
group by date
order by date;

-- Q6. Sales Analysis: Identify the date with the highest total revenue.
-- Business Purpose: Identify the best-performing sales day to understand
-- when the business generated its highest daily revenue.
select
    date,
    sum(total_amount_inr) as daily_revenue
from cleaned_grocery_data
group by date
order by daily_revenue 
desc limit 1 ;

-- Q7. Sales Analysis: Calculate total revenue generated by each payment method.
-- Business Purpose: Understand which payment methods contribute the most
-- revenue to the business.
select
Payment_Method,   
 sum(total_amount_inr) as Payment_Method_revenue 
from cleaned_grocery_data
group by Payment_Method 
order by Payment_Method_revenue desc ;

-- Q8. Sales Analysis: Compare total revenue generated by digital
-- and non-digital transactions.
-- Business Purpose: Understand whether digital or non-digital
-- transactions contribute more revenue to the business.
select
    sum(case when is_digital = 1
        then total_amount_inr else 0 end) as digital_revenue,
    sum(case when is_digital = 0
        then total_amount_inr else 0 end) as non_digital_revenue
from cleaned_grocery_data;

-- Q9. Sales Analysis: Calculate total revenue for each city.
-- Business Purpose: Identify which cities generate the highest
-- revenue to understand geographical sales performance.
select city,
 sum(total_amount_inr) as city_vise_revenue 
 from cleaned_grocery_data
 group by city
 order by city_vise_revenue desc ;
 
 -- Q10. Sales Analysis: Calculate the percentage of total revenue
-- contributed by each payment method.
-- Business Purpose: Understand the revenue contribution of each
-- payment method as a percentage of overall sales.
select
    payment_method,
    round(
        sum(total_amount_inr) * 100.0
        / (select sum(total_amount_inr) from cleaned_grocery_data),
        2
    ) as revenue_percentage
from cleaned_grocery_data
group by payment_method
order by revenue_percentage desc;

-- ===========================================
-- 5. CUSTOMER ANALYSIS
-- ===========================================
-- Q1. Customer Analysis: Calculate total revenue generated by each customer.
-- Business Purpose: Identify how much each customer contributes to overall grocery sales.
select
    customer_id,
    sum(total_amount_inr) as total_revenue_by_customer
from cleaned_grocery_data
group by customer_id
order by total_revenue_by_customer desc;
 
 -- Q2. customer analysis: identify the top 10 customers by revenue.
-- business purpose: identify the highest-spending customers to understand
-- which customers contribute the most to grocery sales.
select
    customer_id,
    sum(total_amount_inr) as total_revenue_by_customer
from cleaned_grocery_data
group by customer_id
order by total_revenue_by_customer desc
limit 10;

-- Q3. customer analysis: calculate the total number of transactions made by each customer.
-- business purpose: understand customer purchasing frequency and identify active customers.
select
    customer_id,
    count(transaction_id) as total_transactions
from cleaned_grocery_data
group by customer_id
order by total_transactions desc;

-- Q4. customer analysis: identify customers spending above the average customer revenue.
-- business purpose: identify high-value customers who contribute more revenue than the average.
select
    customer_id,
    sum(total_amount_inr) as total_spending
from cleaned_grocery_data
group by customer_id
having sum(total_amount_inr) >
(
    select avg(customer_revenue)
    from (
        select
            customer_id,
            sum(total_amount_inr) as customer_revenue
        from cleaned_grocery_data
        group by customer_id
    ) as customer_data
);

-- Q5. Customer Analysis: Identify customers who have made more than 5 transactions.
-- Business Purpose: Identify frequent customers to understand customer loyalty and purchasing behaviour.
select Customer_ID,
 count(Transaction_ID) as total_Trasactions
 from cleaned_grocery_data
 group by customer_id
 having count(Transaction_ID) > 5;
 
-- Q6. Customer Analysis: Calculate the average spending per transaction for each customer.
-- Business Purpose: Understand how much each customer spends on average per transaction and identify high-value purchasing behaviour.
select
    customer_id,
    sum(total_amount_inr) as total_spending,
    count(transaction_id) as total_transactions,
    round(
        sum(total_amount_inr) / count(transaction_id), 2
    ) as average_spending
from cleaned_grocery_data
group by customer_id
order by average_spending desc;

-- Q7. Customer Analysis: Identify customers who have purchased products from more than one category.
-- Business Purpose: Understand customer preferences and identify customers who purchase across multiple product categories.
select
    customer_id,
    count(distinct category) as purchased_category
from cleaned_grocery_data
group by customer_id
having count(distinct category) > 1;

-- Q8. Customer Analysis: Identify customers who have used more than one payment method.
-- Business Purpose: Understand customer payment preferences and identify customers who use multiple payment methods.
select 
customer_id,
count(distinct payment_method) as Total_payment_methods
from cleaned_grocery_data
group by customer_id
having count(distinct payment_method) >1;

-- Q9. Customer Analysis: Identify the customers who have generated the highest average transaction value.
-- Business Purpose: Identify customers who typically spend more per transaction and understand high-value purchasing behaviour.
select 
customer_id,
avg (total_amount_inr) as avg_of_trasaction_value
from cleaned_grocery_data
group by customer_id
order by avg_of_trasaction_value desc 
limit 1; 

-- Q10. Customer Analysis: Calculate the total discount amount received by each customer.
-- Business Purpose: Understand how much discount each customer receives and identify customers benefiting most from promotional offers.
select 
customer_id,
round(
sum(Discount_Amount),2) as Discount_Amount 
from cleaned_grocery_data
group by customer_id
order by Discount_Amount desc;

-- ===========================================
-- 6.Product Analysis
-- ===========================================
-- Q1. Product Analysis: Calculate total revenue generated by each product.
-- Business Purpose: Identify which products contribute the most revenue to the grocery business and understand product-wise sales performance.
select 
Product_Name,
round(
sum(Total_Amount_INR),2) as total_revenue
from cleaned_grocery_data
group by Product_Name
order by total_revenue desc;

-- Q2. Product Analysis: Identify the top 10 best-selling products based on total quantity sold.
-- Business Purpose: Identify the most popular products based on sales volume and understand customer product preferences.

select
Product_Name,
sum(Quantity) as total_Quantity
from cleaned_grocery_data
group by Product_Name
order by total_Quantity desc
limit 10;
 
 -- Q3. Product Analysis: Identify the product with the highest unit price.
-- Business Purpose: Identify the most expensive product in the grocery dataset to understand product pricing.
select 
Product_Name,
Unit_Price_INR
from cleaned_grocery_data
order by Unit_Price_INR desc
limit 1;

-- Q4. Product Analysis: Calculate the average selling price of each product.
-- Business Purpose: Understand the average selling price of each product and compare product pricing across the grocery business.
select
Product_Name,
round(
avg(Unit_Price_INR),2) as avg_price
from cleaned_grocery_data
group by Product_Name
order by avg_price desc;

-- Q5. Product Analysis: Identify products that have generated revenue above the average product revenue.
-- Business Purpose: Identify high-performing products that generate more revenue than the average product and understand their contribution to business sales.
select
    product_name,
    round(sum(total_amount_inr), 2) as total_revenue
from cleaned_grocery_data
group by product_name
having sum(total_amount_inr) >
(
    select avg(product_revenue)
    from
    (
        select
            product_name,
            sum(total_amount_inr) as product_revenue
        from cleaned_grocery_data
        group by product_name
    ) as product_data
);

-- Q6. Product Analysis: Calculate the total quantity sold for each product category.
-- Business Purpose: Understand which product categories sell the highest quantity and identify popular grocery categories.
select
Category,
sum(Quantity) as total_Quantity
  from cleaned_grocery_data
  group by Category
  order by total_Quantity desc;

-- Q7. Product Analysis: Identify the brand that generates the highest revenue.
-- Business Purpose: Understand which brands contribute the most revenue and identify the strongest-performing brands in the grocery business.
select
Brand,
round(
sum(total_amount_inr),2) as high_revenue
  from cleaned_grocery_data 
  group by Brand
  order by high_revenue desc
  limit 1;

-- Q8. Product Analysis: Identify products that have never received a discount.
-- Business Purpose: Identify products sold without discounts to understand pricing strategies and promotional activities.
select
    product_name
from cleaned_grocery_data
group by product_name
having max(discount_percent) = 0;
  
-- Q9. Product Analysis: Identify the top 5 products that received the highest total discount amount.
-- Business Purpose: Identify products receiving the largest total discounts and understand which products contribute most to promotional spending.
select 
product_name,round(
sum(Discount_Amount),2) as total_discount
from cleaned_grocery_data 
group by product_name
order by total_discount desc
limit 5;

-- Q10. Product Analysis: Calculate the total revenue generated by each product category and brand combination.
-- Business Purpose: Understand which brands perform best within each product category and identify profitable brand-category combinations.
select 
Brand,Category,
round(
sum(total_amount_inr),2) as high_revenue
from cleaned_grocery_data 
group by Brand,Category
order by high_revenue desc;

-- ===========================================
-- 7.  City and Store Analysis
-- ===========================================

-- Q1. City and Store Analysis: Calculate the total revenue generated by each store.
-- Business Purpose: Identify the highest-revenue stores and compare store-wise sales performance to understand which locations contribute most to the business.
select 
Store_ID,
round(
sum(total_amount_inr),2) as high_revenue_store
from cleaned_grocery_data 
group by Store_ID
order by high_revenue_store desc ;

-- Q2. City and Store Analysis: Calculate the total number of transactions made by each store.
-- Business Purpose: Understand customer activity at each store and identify which stores handle the highest number of transactions.
select 
Store_ID,
count(Transaction_ID) as Total_transactions
from cleaned_grocery_data 
group by Store_ID
order by Total_transactions desc;

-- Q3. City and Store Analysis: Identify the city that generates the highest revenue.
-- Business Purpose: Identify the best-performing city based on revenue and understand geographical sales performance.
select 
city,
round(
sum(total_amount_inr),2) as high_revenue_city
from cleaned_grocery_data 
group by city 
order by high_revenue_city desc
limit 1;

-- Q4. City and Store Analysis: Calculate the total quantity of products sold by each store.
-- Business Purpose: Understand product sales volume at each store and identify which stores sell the highest quantity of products.
select
Store_ID,
sum(Quantity) as total_products_sold
from cleaned_grocery_data 
group by Store_ID 
order by total_products_sold desc; 

-- Q5. City and Store Analysis: Calculate the average transaction value for each city.
-- Business Purpose: Identify which cities have customers making higher-value transactions.
select 
city,
round(
avg(total_amount_inr),2) as  average_transaction_value
from cleaned_grocery_data 
group by city
order by average_transaction_value desc;

-- Q6. City and Store Analysis: Calculate the total quantity of products sold in each city.
-- Business Purpose: Identify cities with the highest product sales volume.
select
city,
sum(Quantity) as total_products_sold
from cleaned_grocery_data 
group by city 
order by total_products_sold desc; 

-- Q7. City and Store Analysis: Find the store with the highest average transaction value.
-- Business Purpose: Identify which store generates the highest value per transaction.
select
Store_ID,
round(
avg(total_amount_inr),2) as highest_Avg
from cleaned_grocery_data 
group by Store_ID
order by highest_Avg desc
limit 1;

-- Q8. City and Store Analysis: Find the store with the highest total revenue.
-- Business Purpose: Identify the top revenue-generating store.
select 
Store_ID,
round(
sum(total_amount_inr),2) as highest_revenue
from cleaned_grocery_data 
group by Store_ID
order by highest_revenue desc
limit 1;

-- Q9. City and Store Analysis: Calculate the number of distinct customers at each store.
-- Business Purpose: Identify which stores serve the most unique customers.
select
Store_ID,
count(distinct  Customer_ID) as Total_customers
from cleaned_grocery_data 
group by Store_ID
order by Total_customers desc;

-- Q10. City and Store Analysis: Find the city with the highest number of distinct customers.
-- Business Purpose: Identify which city has the largest customer base.
select
city,
count(distinct  Customer_ID) as Total_customers
from cleaned_grocery_data 
group by city
order by Total_customers desc
limit 1;

-- ===========================================
-- 8.  Business Insights
-- ===========================================

-- Q1. Business Insights: Identify the month that generated the highest revenue.
-- Business Purpose: Identify the best-performing month based on total revenue.
select
    year(date) as year,
    month(date) as month,
    round(sum(total_amount_inr), 2) as total_revenue
from cleaned_grocery_data
group by year(date), month(date)
order by total_revenue desc
limit 1;
-- Q2. Business Insights: Identify the payment method that generates the highest revenue.
-- Business Purpose: Determine which payment method contributes the most to total revenue.
select
Payment_Method,
round(
sum(total_amount_inr),2) as Total_revenue
from cleaned_grocery_data
group by Payment_Method
order by Total_revenue desc
limit 1;

-- Q3. Business Insights: Identify the product category that generates the highest revenue.
-- Business Purpose: Find the category contributing the most to overall sales revenue.
select
Category,
round(
sum(total_amount_inr),2) as Total_revenue
from cleaned_grocery_data
group by Category 
order by Total_revenue desc
limit 1;

-- Q4. Business Insights: Rank brands by revenue within each product category.
-- Business Purpose: Compare brand performance and identify top-performing brands in each category.
select
    Category,
    Brand,
    round(
	sum(total_amount_inr),2) as Total_revenue,
    dense_rank() OVER (
        partition by  Category
        order by  sum(total_amount_inr) desc
    ) as Brand_Rank
from cleaned_grocery_data
group by 
    Category,Brand;
    
-- Q5. Advanced SQL: Find the top 3 customers by total spending in each city.
-- Business Purpose: Identify high-value customers in every city for targeted marketing.
with customer_ranking as (
    select
        customer_id,
        city,
        round(sum(total_amount_inr), 2) as total_spending,
        dense_rank() over (
            partition by city
            order by sum(total_amount_inr) desc
        ) as rnk
    from cleaned_grocery_data
    group by customer_id, city
)
select *
from customer_ranking
where rnk <= 3
order by city, rnk;

-- Q6. Advanced SQL: Compare monthly revenue with the previous month using LAG().
-- Business Purpose: Identify monthly revenue growth or decline.
with monthly_revenue as (
    select
        month(date) as month,
        round(sum(total_amount_inr), 2) as total_revenue
    from cleaned_grocery_data
    group by month(date)
),
revenue_comparison as (
    select
        month,
        total_revenue,
        lag(total_revenue) over(order by month) as previous_month_revenue
    from monthly_revenue
)
select
    month,
    total_revenue,
    previous_month_revenue,
    round(total_revenue - previous_month_revenue, 2) as revenue_difference
from revenue_comparison;

-- Q7. Advanced SQL: Compare monthly revenue with the next month's revenue using LEAD().
-- Business Purpose: Analyse upcoming monthly revenue changes and sales trends.
 
with monthly_revenue as (
    select
        month(date) as month,
        round(sum(total_amount_inr), 2) as total_revenue
    from cleaned_grocery_data
    group by month(date)
)
select
    month,
    total_revenue,
    lead(total_revenue) over(order by month) as next_month_revenue,
    round(
        lead(total_revenue) over(order by month) - total_revenue,
        2
    ) as revenue_difference
from monthly_revenue;

-- Q8. Advanced SQL: Find the latest transaction made by each customer.
-- Business Purpose: Identify each customer's most recent purchase and analyse customer activity.
with latest_transaction as (
    select
        customer_id,
        transaction_id,
        date,
        total_amount_inr,
        row_number() over (
            partition by customer_id
            order by date desc, transaction_id desc
        ) as rn
    from cleaned_grocery_data
)
select
    customer_id,
    transaction_id,
    date,
    total_amount_inr
from latest_transaction
where rn = 1;


-- Q9. Business Insights: Find the top 5 customers based on total spending.
-- Business Purpose: Identify the highest-value customers for targeted marketing.
select
customer_id,
sum(total_amount_inr) as total_spendings
    from cleaned_grocery_data
    group by customer_id 
    order by total_spendings desc
    limit 5;
    
-- Q10. Business Insights: Find the category with the highest average discount percentage.
-- Business Purpose: Evaluate discount strategies across product categories.
select
    category,
    round(avg(discount_percent), 2) as average_discount
from cleaned_grocery_data
group by category
order by average_discount desc
limit 1;

-- ===========================================
-- 9.  Business Recommendations
-- ===========================================

-- Q1. Identify the top 5 categories by revenue and calculate their percentage contribution to overall revenue.
-- Business Purpose: Help management prioritize high-revenue categories and plan business strategies.
with category_revenue as (
    select 
        category, 
        sum(total_amount_inr) as total_category_revenue
    from cleaned_grocery_data
    group by category
)
select 
    category,
    total_category_revenue,
    round(
        (total_category_revenue * 100.0) / sum(total_category_revenue) over (), 
        2
    ) as revenue_contribution_pct
from category_revenue
order by total_category_revenue desc
limit 5;

-- Q2. Identify the top 5 customers by total spending and calculate their percentage contribution to overall revenue.
-- Business Purpose: Help management identify high-value customers and plan loyalty rewards and customer retention campaigns.

with customer_revenue as (
    select
        customer_id,
        sum(total_amount_inr) as total_spending
    from cleaned_grocery_data
    group by customer_id
)
select
    customer_id,
    round(total_spending, 2) as total_spending,
    round(
        (total_spending * 100.0) / sum(total_spending) over (),
        2
    ) as revenue_contribution_pct
from customer_revenue
order by total_spending desc
limit 5;

-- Q3. Identify the top 5 stores by total revenue and calculate their percentage contribution to overall revenue.
-- Business Purpose: Help management identify high-performing stores and evaluate their contribution to total business revenue.
with store_revenue as (
    select
        store_id,
        sum(total_amount_inr) as total_revenue
    from cleaned_grocery_data
    group by store_id
)
select
    store_id,
    round(total_revenue, 2) as total_revenue,
    round(
        (total_revenue * 100.0) / sum(total_revenue) over (),
        2
    ) as revenue_contribution_pct
from store_revenue
order by total_revenue desc
limit 5;

-- Q4. Identify the top 5 cities by total revenue and calculate their percentage contribution to overall revenue.
-- Business Purpose: Help management identify high-revenue cities and plan regional marketing and expansion strategies.
with city_revenue as (
    select
        city,
        sum(total_amount_inr) as total_revenue
    from cleaned_grocery_data
    group by city
)
select
    city,
    round(total_revenue, 2) as total_revenue,
    round(
        (total_revenue * 100.0) / sum(total_revenue) over (),
        2
    ) as revenue_contribution_pct
from city_revenue
order by total_revenue desc
limit 5;

-- Q5. Identify the top 10 products by total revenue and calculate their percentage contribution to overall revenue.
-- Business Purpose: Help management identify high-revenue products and make better inventory and purchasing decisions.
with product_revenue as (
    select
        Product_Name,
        sum(total_amount_inr) as total_revenue
    from cleaned_grocery_data
    group by Product_Name
)
select
    Product_Name,
    round(total_revenue, 2) as total_revenue,
    round(
        (total_revenue * 100.0) / sum(total_revenue) over (),
        2
    ) as revenue_contribution_pct
from product_revenue
order by total_revenue desc
limit 10;

-- Q6. Identify the top 3 payment methods by total revenue and calculate their percentage contribution to overall revenue.
-- Business Purpose: Help management understand customer payment preferences and improve payment options.
with payment_revenue as (
    select
        Payment_Method,
        sum(total_amount_inr) as total_revenue
    from cleaned_grocery_data
    group by Payment_Method
)
select
    Payment_Method,
    round(total_revenue, 2) as total_revenue,
    round(
        (total_revenue * 100.0) / sum(total_revenue) over (),
        2
    ) as revenue_contribution_pct
from payment_revenue
order by total_revenue desc
limit 3;

-- Q7. Identify the top 5 brands by total revenue and calculate their percentage contribution to overall revenue.
-- Business Purpose: Help management identify high-revenue brands and make better brand partnership and inventory decisions.
with brand_revenue as (
    select
        Brand,
        sum(total_amount_inr) as total_revenue
    from cleaned_grocery_data
    group by Brand
)
select
    Brand,
    round(total_revenue, 2) as total_revenue,
    round(
        (total_revenue * 100.0) / sum(total_revenue) over (),
        2
    ) as revenue_contribution_pct
from brand_revenue
order by total_revenue desc
limit 5;

-- Q8. Identify the top 5 categories by total discount amount and calculate their percentage contribution to overall discounts.
-- Business Purpose: Help management identify high-discount categories and evaluate discount spending strategies.
with category_discount as (
    select
        category,
        sum(discount_amount) as total_discount
    from cleaned_grocery_data
    group by category
)
select
    category,
    round(total_discount, 2) as total_discount,
    round(
        (total_discount * 100.0) / sum(total_discount) over (),
        2
    ) as discount_contribution_pct
from category_discount
order by total_discount desc
limit 5;