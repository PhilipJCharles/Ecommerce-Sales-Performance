USE ecd;

CREATE VIEW vw_product_performance AS
SELECT
    p.product_name,
    p.product_category,
    p.brand,
    SUM(oi.quantity) AS units_sold,
    ROUND(SUM(oi.quantity * oi.unit_price * (1 - oi.discount_pct)), 2) AS net_sales,
    ROUND(SUM(oi.quantity * p.unit_cost), 2) AS cogs,
    ROUND(
        SUM(oi.quantity * oi.unit_price * (1 - oi.discount_pct))
        - SUM(oi.quantity * p.unit_cost),
        2
    ) AS gross_profit
FROM order_items oi
JOIN products p
    ON oi.product_id = p.product_id
GROUP BY
    p.product_name,
    p.product_category,
    p.brand
ORDER BY net_sales DESC;
