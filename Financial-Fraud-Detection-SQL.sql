CREATE TABLE bank_transactions (
    transaction_id INT PRIMARY KEY,
    customer_name VARCHAR(50),
    amount DECIMAL(10, 2),
    location VARCHAR(50),
    device_id VARCHAR(50),
    is_fraud INT 
);
INSERT INTO bank_transactions VALUES 
(1, 'John Doe', 5000, 'Lagos', 'Phone_A', 0),
(2, 'John Doe', 7000, 'Lagos', 'Phone_A', 0),
(3, 'John Doe', 450000, 'Abuja', 'Phone_B', 1), -- Fraud: Huge amount & New location
(4, 'Musa Ali', 2000, 'Kano', 'Phone_C', 0),
(5, 'Musa Ali', 3000, 'London', 'Phone_X', 1),  -- Fraud: Impossible Travel
(6, 'Grace Okon', 15000, 'Port Harcourt', 'Phone_D', 0),
(7, 'Grace Okon', 15500, 'Port Harcourt', 'Phone_D', 0),
(8, 'Grace Okon', 14800, 'Port Harcourt', 'Phone_D', 0),
(9, 'Grace Okon', 500000, 'Lagos', 'Phone_Z', 1), -- Fraud: Outlier Amount
(10, 'Musa Ali', 1000, 'Kano', 'Phone_C', 0),
(11, 'Femi Ezekiel', 10000, 'Ogun', 'Phone_E', 0),
(12, 'Micheal Jordan', 7000, 'Lagos', 'Phone_F', 0),
(13, 'Femi Ezekiel', 9000, 'Lagos', 'Phone_P', 1), -- Fraud: New Device
(14, 'Micheal Jordan', 5000, 'Ibadan', 'Phone_G', 1), -- Fraud: New location
(15, 'Adele Micheal', 9000, 'Port Harcourt', 'Phone_H', 0),
(16, 'Adele Micheal', 5000, 'Port Harcourt', 'Phone_I', 1), -- Fraud: New Device
(17, 'Adele Micheal', 500000, 'Port Harcourt', 'Phone_I', 1), -- Fraud: Huge Amount
(18, 'Elizabeth Smith', 30000, 'Lagos', 'phone_j', 0),
(19, 'Elizabeth Smith', 60000, 'Abuja', 'phone_j', 1), -- Fraud: New location
(20, 'Elizabeth Smith', 50000, 'Lagos', 'phone_k', 1); -- Fraud: New device
SELECT
customer_name,
COUNT(*) AS number_of_trans,
MIN(amount) AS minimum_spending,
AVG(amount) AS average_spending,
MAX(amount) AS highest_spend
FROM bank_transactions
GROUP BY customer_name
ORDER BY number_of_trans DESC;
SELECT 
    customer_name, 
    AVG(amount) AS normal_spending_average,
    MAX(amount) AS highest_single_spend 
FROM bank_transactions
GROUP BY customer_name;
SELECT 
    location, 
    COUNT(*) AS total_transactions,
    SUM(is_fraud) AS fraudulent_transactions,
    ROUND(SUM(is_fraud) * 100 / COUNT(*) , 2) AS fraud_rate_percentage
FROM bank_transactions
GROUP BY location
ORDER BY fraud_rate_percentage DESC;
SELECT 
    t1.customer_name,
    t1.location AS first_location,
    t2.location AS second_location,
    t1.device_id AS first_device,
    t2.device_id AS second_device
FROM bank_transactions t1
INNER JOIN bank_transactions t2 
    ON t1.customer_name = t2.customer_name 
    AND t1.location <> t2.location;