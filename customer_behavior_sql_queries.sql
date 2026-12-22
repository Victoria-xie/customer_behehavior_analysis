SELECT * FROM customer_behavior.customer;

-- Q1 男性和女性客户的总营收是多少
SELECT
	gender,
    SUM(purchase_amount) AS revenue
FROM customer
GROUP BY gender;

-- Q2 哪些用户用了优惠券但是消费高于平均消费水平？
SELECT 
	customer_id,
    purchase_amount,
	(SELECT AVG(purchase_amount) FROM customer) AS avg_amount
FROM customer 
WHERE  purchase_amount > (SELECT AVG(purchase_amount) AS avg_amount FROM customer)
AND discount_applied = 'Yes';

-- Q3哪五款产品的平均评价分最高
-- 因为持续高评分的产品会在营销活动中被重点突出
select 
	item_purchased,
    ROUND(AVG(review_rating), 2) as avg_product_rating
from customer
group by item_purchased
order by  avg_product_rating desc
limit 5;
-- Q4 比较标准配送和快递配送的平均购买金额
-- 哪个花费多就对哪个配送方式的投入更多
select 
	shipping_type,
	ROUND(AVG(purchase_amount) , 2) AS avg_purchase_amount
from customer
where shipping_type in( 'Standard' , 'Express' )
group by shipping_type;

-- Q5 订阅客户会花更多钱吗  比较不同订阅状态的客户的总消费额和平均金额
select
	subscription_status,
    COUNT(customer_id )AS total_customer,
    ROUND(SUM(purchase_amount) , 2) AS total_revenue,
    ROUND(AVG(purchase_amount) , 2) AS avg_spend
from customer
group by subscription_status
order by total_revenue desc, avg_spend desc;

-- Q6 哪5款产品应用的折扣比例最高
-- 为了找出最依赖折扣才能消费出去的产品
-- 一个帽子10件中有5件卖出去的是打折的
select 
	item_purchased,
    ROUND(100 * SUM(CASE WHEN  discount_applied= 'Yes' THEN  1 ELSE 0 END ) / COUNT(*) ,
			2
        ) AS discount_rate
from customer
group by item_purchased
order by discount_rate desc
limit 5;

-- Q7 根据购买次数划分客户忠诚度
-- 1次 新客户 [2,10]回头客 >10忠粉
-- 统计不同类型的粉丝数量
WITH customer_type AS(
SELECT
	customer_id,
	previous_purchases,
	CASE 
		WHEN previous_purchases = 1 THEN 'new'
		WHEN previous_purchases BETWEEN 2 AND 10 THEN 'returning_customer'
		ELSE 'loyal_customer '
		END AS customer_segment
FROM customer)
SELECT 
	customer_segment,
    COUNT(*) as 'number_of_customers'
FROM customer_type 
GROUP BY customer_segment;

-- Q8 每个类别中购买量最高的前三款产品是什么
-- 购买量不是客户以前购买次数的和而是订单有多少个
-- 有不同类别，每一个类别中的不同产品都要计算订单数

-- WITH a1 AS(
-- SELECT 
--     category,
-- 	item_purchased,
-- 	COUNT(customer_id) AS total_purchases
-- FROM customer
-- GROUP BY category,item_purchased
-- ),

-- a2 AS(
-- SELECT 
-- 	category,
--     item_purchased,
--     total_purchases,
-- 	ROW_NUMBER() OVER (partition by category ORDER BY total_purchases DESC ) AS purchases_order_rank
-- FROM a1
-- )
WITH a1 AS(
SELECT 
    category,
	item_purchased,
	COUNT(customer_id) AS total_purchases,
    ROW_NUMBER() OVER (partition by category ORDER BY COUNT(customer_id) DESC ) AS item_purchases_order_rank
FROM customer
GROUP BY category,item_purchased
)

SELECT 
	item_purchases_order_rank,
	category,
    item_purchased,
    total_purchases
FROM a1
WHERE item_purchases_order_rank <=3;

-- Q9回头客(回头客是以前购买次数>5)更有可能订阅吗？
-- 算回头客的中订阅状态的订单数

SELECT 
	subscription_status,
    COUNT(customer_id) AS subscription_count
FROM customer
WHERE previous_purchases > 5
GROUP BY subscription_status;

-- Q10 不同年龄组的营收状况
-- 用于分析哪个年龄段的人对企业最有价值
select
	age_group,
    sum(purchase_amount) AS total_revenue,
    count(customer_id) AS number_of_customer,
    sum(purchase_amount) / count(customer_id) as avg_total_revenue
from customer
group by age_group
order by total_revenue desc,avg_total_revenue desc;



    