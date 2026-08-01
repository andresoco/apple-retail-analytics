-- Revenue by Product Category

SELECT
    c.category_name,
    SUM(s.sales_amount) AS total_revenue
FROM sales s
JOIN products p ON s.product_id = p.product_id
JOIN categories c ON p.category_id = c.category_id
GROUP BY c.category_name
ORDER BY total_revenue DESC;
