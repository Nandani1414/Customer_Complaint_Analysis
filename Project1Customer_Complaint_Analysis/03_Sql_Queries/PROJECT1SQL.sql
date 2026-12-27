
CREATE TABLE customer_complaints (
    complaint_id VARCHAR(20),
    order_id VARCHAR(20),
    customer_id VARCHAR(20),
    order_date DATE,
    complaint_date DATE,
    complaint_category VARCHAR(100),
    product_category VARCHAR(100),
    order_value_inr NUMERIC(12,2),
    refund_amount_inr NUMERIC(12,2),
    payment_method VARCHAR(50),
    assigned_department VARCHAR(100),
    priority VARCHAR(30),
    resolution_status VARCHAR(50),
    resolution_date DATE,
    refund_status VARCHAR(50),
    refund_requested_date DATE,
    refund_processed_date DATE,
    customer_satisfaction_score NUMERIC(3,1),
    escalated VARCHAR(10)
);

SELECT COUNT(*)
FROM customer_complaints;

SELECT
    complaint_category,
    COUNT(*) AS total_complaints
FROM customer_complaints
GROUP BY complaint_category
ORDER BY total_complaints DESC;

-- Analysis 2: Complaint Resolution Status Analysis
SELECT
    resolution_status,
    COUNT(*) AS total_complaints
FROM customer_complaints
GROUP BY resolution_status
ORDER BY total_complaints DESC;

-- Analysis 3: Refund Status Analysis

SELECT
    refund_status,
    COUNT(*) AS total_complaints
FROM customer_complaints
GROUP BY refund_status
ORDER BY total_complaints DESC;
-- Analysis 4: Department-wise Complaint Analysis

SELECT
    assigned_department,
    COUNT(*) AS total_complaints
FROM customer_complaints
GROUP BY assigned_department
ORDER BY total_complaints DESC;
-- Analysis 5: Average Customer Satisfaction by Complaint Category

SELECT
    complaint_category,
    ROUND(AVG(customer_satisfaction_score), 2) AS avg_satisfaction_score
FROM customer_complaints
GROUP BY complaint_category
ORDER BY avg_satisfaction_score ASC;

-- Analysis 6: Average Complaint Resolution Time by Category

SELECT
    complaint_category,
    ROUND(
        AVG(resolution_date - complaint_date),
        2
    ) AS avg_resolution_days
FROM customer_complaints
WHERE resolution_date IS NOT NULL
GROUP BY complaint_category
ORDER BY avg_resolution_days DESC;

-- Analysis 7: Average Refund Processing Time

SELECT
    complaint_category,
    ROUND(
        AVG(refund_processed_date - refund_requested_date),
        2
    ) AS avg_refund_processing_days
FROM customer_complaints
WHERE refund_processed_date IS NOT NULL
  AND refund_requested_date IS NOT NULL
GROUP BY complaint_category
ORDER BY avg_refund_processing_days DESC;

-- Analysis 8: High-Priority Complaint Analysis

SELECT
    priority,
    resolution_status,
    COUNT(*) AS total_complaints
FROM customer_complaints
WHERE LOWER(priority) = 'high'
GROUP BY priority, resolution_status
ORDER BY total_complaints DESC;

SELECT
    complaint_category,
    COUNT(*) AS total_complaints
FROM customer_complaints
GROUP BY complaint_category
ORDER BY total_complaints DESC;

-- Query 2: Department-wise Complaint Analysis
-- Purpose: Har department ko assigned total complaints count karna.

SELECT
    assigned_department,       -- Department ka naam show karta hai
    COUNT(*) AS total_complaints -- Har department ki complaints count karta hai

FROM customer_complaints       -- Data complaints table se fetch karta hai

GROUP BY assigned_department   -- Department-wise records group karta hai

ORDER BY total_complaints DESC; -- Highest complaint count pehle show karta hai

-- Query 3: Refund Status Analysis
-- Purpose: Different refund statuses ke total complaints count karna.

SELECT
    refund_status,                 -- Refund ka current status show karta hai
    COUNT(*) AS total_complaints   -- Har status ke complaints count karta hai

FROM customer_complaints           -- Complaints table se data fetch karta hai

GROUP BY refund_status             -- Refund status ke according grouping karta hai

ORDER BY total_complaints DESC;    -- Highest count ko sabse pehle show karta hai

-- Query 4: Escalated Complaints Analysis
-- Purpose: Escalated aur non-escalated complaints ka count nikalna.

SELECT
    escalated,                       -- Complaint escalate hui ya nahi
    COUNT(*) AS total_complaints     -- Har group ki total complaints count karna

FROM customer_complaints             -- Complaints table se data lena

GROUP BY escalated                   -- Escalation status ke according grouping

ORDER BY total_complaints DESC;      -- Highest count pehle show karna

-- Query 5: Customer Satisfaction Analysis
-- Purpose: Har complaint category ka average satisfaction score calculate karna.

SELECT
    complaint_category,                       -- Complaint ki category
    ROUND(AVG(customer_satisfaction_score), 2)
        AS avg_satisfaction_score             -- Average score ko 2 decimal tak round karna

FROM customer_complaints                      -- Complaints table se data lena

GROUP BY complaint_category                   -- Category-wise grouping karna

ORDER BY avg_satisfaction_score ASC;          -- Lowest satisfaction ko pehle show karna


