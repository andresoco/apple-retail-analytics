-- Sales by Country

SELECT
    st.country,
    SUM(s.sales_amount) AS total_sales,
    COUNT(*) AS total_transactions
FROM sales s
JOIN stores st ON s.store_id = st.store_id
GROUP BY st.country
ORDER BY total_sales DESC;
