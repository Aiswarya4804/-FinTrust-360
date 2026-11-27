create database financial;
use financial;
select * from FinTrust;

-- Total complaints
SELECT COUNT(*) AS Total_Complaints
FROM FinTrust;

-- Monthly complaint trends
SELECT FORMAT(date_received, 'yyyy-MM') AS Complaint_Month,COUNT(*) AS Total_Complaints
FROM FinTrust
GROUP BY FORMAT(date_received, 'yyyy-MM')
ORDER BY Complaint_Month;

-- Complaints by financial product
SELECT financial_product,COUNT(*) AS Total_Complaints
FROM FinTrust
GROUP BY financial_product
ORDER BY Total_Complaints DESC;

-- Most frequently reported issues
SELECT issue_category,COUNT(*) AS Total_Complaints
FROM FinTrust
GROUP BY issue_category
ORDER BY Total_Complaints DESC;

-- Complaints by company
SELECT company_name,COUNT(*) AS Total_Complaints
FROM FinTrust
GROUP BY company_name
ORDER BY Total_Complaints DESC;

-- Complaints by customer state
SELECT state,COUNT(*) AS Total_Complaints
FROM FinTrust
GROUP BY state
ORDER BY Total_Complaints DESC;

-- Timely response percentage
SELECT
    COUNT(CASE WHEN timely_response = 'Yes' THEN 1 END) AS Timely,
    COUNT(CASE WHEN timely_response = 'No' THEN 1 END) AS Delayed_Complaints,
    ROUND(100.0 * COUNT(CASE WHEN timely_response = 'Yes' THEN 1 END)
    / NULLIF(COUNT(*), 0), 2) AS Timely_Response_Percentage
FROM FinTrust
WHERE response_status = 'Closed';


-- Average response time
SELECT ROUND(AVG(DATEDIFF(date_company_responded, date_received)), 2) AS Average_Response_Days
FROM FinTrust
WHERE response_status = 'Closed'
AND date_company_responded IS NOT NULL;






