-- Warranty Analysis

SELECT
    w.warranty_status,
    COUNT(*) AS warranty_cases,
    ROUND(AVG(DATEDIFF(day, w.purchase_date, w.claim_date)), 2) AS avg_resolution_days
FROM warranties w
GROUP BY w.warranty_status
ORDER BY warranty_cases DESC;
