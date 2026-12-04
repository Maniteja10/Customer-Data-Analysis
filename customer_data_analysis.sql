show databases;

use  project_customer_segmentation;

show tables;

select * from customer;

# 1. How is the shopping distribution according to gender?

select gender, count(invoice_no) as total_transactions, count(distinct customer_id) as total_customers,
    round(
        count(invoice_no) * 100.0 /
        (select count(invoice_no) from customer),
        2
    ) as shopping_percentage
from customer
group by gender;

# 2. Which gender did we sell more products to?

SELECT
    gender,
    SUM(quantity) AS total_products_sold
FROM customer
GROUP BY gender
ORDER BY total_products_sold DESC;

# 3. Which gender generated more revenue?

select gender,sum(price*quantity) as total_revenue 
from customer
group by gender 
order by total_revenue desc;

# 4. Distribution of purchase categories relative to other columns?

#A. Category distribution by gender

SELECT
    gender,
    category,
    SUM(quantity) AS total_quantity,
    COUNT(invoice_no) AS total_transactions,
    ROUND(SUM(price * quantity), 2) AS total_revenue
FROM customer
GROUP BY gender, category
ORDER BY gender, total_quantity DESC;

#B. Category distribution by age group

SELECT
    CASE
        WHEN age BETWEEN 18 AND 25 THEN '18-25'
        WHEN age BETWEEN 26 AND 35 THEN '26-35'
        WHEN age BETWEEN 36 AND 45 THEN '36-45'
        WHEN age BETWEEN 46 AND 55 THEN '46-55'
        ELSE '56+'
    END AS age_group,
    category,
    SUM(quantity) AS total_quantity,
    ROUND(SUM(price * quantity), 2) AS total_revenue
FROM customer
GROUP BY age_group, category
ORDER BY age_group, total_quantity DESC;

# C. Category distribution by payment method

SELECT
    payment_method,
    category,
    SUM(quantity) AS total_quantity,
    COUNT(invoice_no) AS total_transactions,
    ROUND(SUM(price * quantity), 2) AS total_revenue
FROM customer
GROUP BY payment_method, category
ORDER BY payment_method, total_quantity DESC;

# D. Category distribution by shopping mall

SELECT
    shopping_mall,
    category,
    SUM(quantity) AS total_quantity,
    ROUND(SUM(price * quantity), 2) AS total_revenue
FROM customer
GROUP BY shopping_mall, category
ORDER BY shopping_mall, total_quantity DESC;

# 5. How is the shopping distribution according to age? 

SELECT age,COUNT(invoice_no) AS total_transactions
FROM customer
GROUP BY age
ORDER BY total_transactions DESC;

# 6. Which age cat did we sell more products to? 

select age,sum(quantity) as total  from customer group by age order by total limit 1;

# 7. Which age cat generated more revenue? 

select age,sum(quantity*price) as total from customer group by age order by total desc limit 1;

# 8. Distribution of purchase categories relative to other columns? 

# A Category distribution by age 

SELECT age, category, SUM(quantity) AS total_quantity, ROUND(SUM(price * quantity), 2) AS total_revenue
FROM customer
GROUP BY age, category
ORDER BY age, total_quantity DESC;

# b Category distribution by gender

SELECT gender, category, SUM(quantity) AS total_quantity, ROUND(SUM(price * quantity), 2) AS total_revenue
FROM customer
GROUP BY gender, category
ORDER BY gender, total_quantity DESC;

# C Category distribution by payment method

SELECT payment_method, category, SUM(quantity) AS total_quantity, ROUND(SUM(price * quantity), 2) AS total_revenue
FROM customer
GROUP BY payment_method, category
ORDER BY payment_method, total_quantity DESC;

# d. Category distribution by shopping mall

SELECT shopping_mall, category, SUM(quantity) AS total_quantity, ROUND(SUM(price * quantity), 2) AS total_revenue
FROM customer
GROUP BY shopping_mall, category
ORDER BY shopping_mall, total_quantity DESC;

# 9. Does the payment method have a relation with other columns? 

# A Payment method by gender

SELECT gender, payment_method, COUNT(invoice_no) AS total_transactions, SUM(quantity) AS total_quantity, ROUND(SUM(price * quantity), 2) AS total_revenue
FROM customer
GROUP BY gender, payment_method
ORDER BY gender, total_transactions DESC;

# B  Payment method by age

SELECT age, payment_method, COUNT(invoice_no) AS total_transactions, SUM(quantity) AS total_quantity, ROUND(SUM(price * quantity), 2) AS total_revenue
FROM customer
GROUP BY age, payment_method
ORDER BY age, total_transactions DESC;

# C Payment method by product category

SELECT category, payment_method, COUNT(invoice_no) AS total_transactions, SUM(quantity) AS total_quantity, ROUND(SUM(price * quantity), 2) AS total_revenue
FROM customer
GROUP BY category, payment_method
ORDER BY category, total_transactions DESC;

# D. Payment method by shopping mall

SELECT shopping_mall, payment_method, COUNT(invoice_no) AS total_transactions, SUM(quantity) AS total_quantity, ROUND(SUM(price * quantity), 2) AS total_revenue
FROM customer
GROUP BY shopping_mall, payment_method
ORDER BY shopping_mall, total_transactions DESC;

# 10. How is the distribution of the payment method? 

SELECT
    payment_method,
    COUNT(invoice_no) AS total_transactions,
    ROUND(
        COUNT(invoice_no) * 100.0 /
        (SELECT COUNT(invoice_no) FROM customer),
        2
    ) AS payment_percentage,
    SUM(quantity) AS total_quantity,
    ROUND(SUM(price * quantity), 2) AS total_revenue
FROM customer
GROUP BY payment_method
ORDER BY total_transactions DESC;