use recharge_usage_db;
show tables;
select * from recharge_usage;

USE recharge_usage_db;

-- 1. View all records
SELECT * FROM recharge_usage;

-- 2. Total subscribers
SELECT COUNT(*) AS total_subscribers
FROM recharge_usage;

-- 3. Circle-wise subscribers
SELECT circle, COUNT(*) AS total_subscribers
FROM recharge_usage
GROUP BY circle;

-- 4. Average data usage
SELECT circle,
ROUND(AVG(data_gb_used), 2) AS average_data_usage
FROM recharge_usage
GROUP BY circle;

-- 5. Plan-wise subscribers
SELECT plan_inr, COUNT(*) AS total_subscribers
FROM recharge_usage
GROUP BY plan_inr;

-- 6. Churn analysis
SELECT churned, COUNT(*) AS total_subscribers
FROM recharge_usage
GROUP BY churned;

-- 7. Total recharge amount
SELECT SUM(plan_inr) AS total_recharge
FROM recharge_usage;

-- 8. Circle and plan-wise summary
SELECT circle, plan_inr,
COUNT(*) AS number_of_subscribers,
ROUND(AVG(data_gb_used), 1) AS average_data_gb_used
FROM recharge_usage
GROUP BY circle, plan_inr
ORDER BY circle, plan_inr;



select*from subscribers;

SELECT circle,
       COUNT(*) AS total_subscribers,
       SUM(CASE WHEN churned = 1 
           THEN 1 ELSE 0 END) AS churned_subscribers
FROM subscribers
GROUP BY circle;


select*from subscribers limit 10;

select circle,count(*) as total 
from subscribers
group by circle;

select * from subscribers limit 20;

select*from subscribers limit 5;

use recharge_usage_db;

select * from subscribers_final;

select count(*) as total
from subscribers_final;

select circle, count(*) as total
from subscribers_final
group by circle;

UPDATE subscribers AS s
JOIN subscribers_final AS f
ON s.subscriber_id = f.subscriber_id
SET s.circle = f.circle,
    s.plan_inr = f.plan_inr,
    s.data_gb_used = f.data_gb_used,
    s.recharge_date = f.recharge_date,
    s.churned = f.churned;
    
describe subscribers_final;

describe subscribers;

SELECT COLUMN_NAME, HEX(COLUMN_NAME)
FROM INFORMATION_SCHEMA.COLUMNS
WHERE TABLE_SCHEMA = 'recharge_usage_db'
AND TABLE_NAME = 'subscribers_final';

ALTER TABLE subscribers_final
RENAME COLUMN `ï»¿subscriber_id` TO subscriber_id;

UPDATE subscribers AS s
JOIN subscribers_final AS f
ON s.subscriber_id = f.subscriber_id
SET s.circle = f.circle,
    s.plan_inr = f.plan_inr,
    s.data_gb_used = f.data_gb_used,
    s.recharge_date = f.recharge_date,
    s.churned = f.churned;
    
SELECT circle,
       COUNT(*) AS total_subscribers,
       SUM(churned) AS churned_subscribers
FROM subscribers
GROUP BY circle;

SELECT COUNT(*) AS matched_ids
FROM subscribers AS s
JOIN subscribers_final AS f
ON s.subscriber_id = f.subscriber_id;

UPDATE recharge_usage_db.subscribers AS s
JOIN recharge_usage_db.subscribers_final AS f
ON s.subscriber_id = f.subscriber_id
SET s.circle = f.circle,
    s.plan_inr = f.plan_inr,
    s.data_gb_used = f.data_gb_used,
    s.recharge_date = f.recharge_date,
    s.churned = f.churned;
    
commit;

SELECT * FROM recharge_usage_db.subscribers
LIMIT 10;

describe subscribers;

select*from subscribers limit 5;

USE recharge_usage_db;

INSERT INTO subscribers
(subscriber_id, circle, plan_inr, data_gb_used, recharge_date, churned)
VALUES
('S0201','Gujarat',149,12,'2026-12-01',0),
('S0202','Maharashtra',239,25,'2026-12-01',1),
('S0203','MP',479,35,'2026-12-02',0),
('S0204','Rajasthan',719,50,'2026-12-02',1),
('S0205','Gujarat',239,20,'2026-12-03',0),
('S0206','Maharashtra',479,30,'2026-12-03',0),
('S0207','MP',149,10,'2026-12-04',1),
('S0208','Rajasthan',239,22,'2026-12-04',0),
('S0209','Gujarat',719,55,'2026-12-05',1),
('S0210','Maharashtra',149,15,'2026-12-05',0),
('S0211','MP',239,24,'2026-12-06',0),
('S0212','Rajasthan',479,40,'2026-12-06',1),
('S0213','Gujarat',479,32,'2026-12-07',0),
('S0214','Maharashtra',719,60,'2026-12-07',1),
('S0215','MP',149,11,'2026-12-08',0),
('S0216','Rajasthan',239,28,'2026-12-08',0),
('S0217','Gujarat',149,14,'2026-12-09',1),
('S0218','Maharashtra',479,38,'2026-12-09',0),
('S0219','MP',719,65,'2026-12-10',1),
('S0220','Rajasthan',239,26,'2026-12-10',0);

COMMIT;

select count(*) as total_subscribers
from subscribers;