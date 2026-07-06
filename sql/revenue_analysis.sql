CREATE VIEW vw_revenue_analysis AS
SELECT
    ROUND(SUM(oi.quantity * oi.unit_price), 2) AS gross_sales,
    ROUND(SUM(oi.quantity * oi.unit_price * oi.discount_pct), 2) AS discount_amount,
    ROUND(SUM(oi.quantity * oi.unit_price * (1 - oi.discount_pct)), 2) AS net_sales
FROM order_items AS oi;