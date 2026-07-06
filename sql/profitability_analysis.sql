CREATE VIEW vw_profitability_analysis AS
SELECT
    ROUND(SUM(oi.quantity * oi.unit_price * (1 - oi.discount_pct)), 2) AS net_sales,
    ROUND(SUM(oi.quantity * p.unit_cost), 2) AS cogs,
    ROUND(
        SUM(oi.quantity * oi.unit_price * (1 - oi.discount_pct))
        - SUM(oi.quantity * p.unit_cost),
        2
    ) AS gross_profit,
    ROUND(
        (
            SUM(oi.quantity * oi.unit_price * (1 - oi.discount_pct))
            - SUM(oi.quantity * p.unit_cost)
        )
        / SUM(oi.quantity * oi.unit_price * (1 - oi.discount_pct)),
        4
    ) AS gross_margin_pct
FROM order_items oi
JOIN products p
    ON oi.product_id = p.product_id;