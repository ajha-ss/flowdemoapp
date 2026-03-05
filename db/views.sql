CREATE OR REPLACE VIEW user_total_spend AS
SELECT u.id    AS user_id,
       u.name,
       COALESCE(SUM(o.total), 0) AS total_spent
FROM   users u
LEFT JOIN orders o ON o.user_id = u.id
GROUP BY u.id, u.name;

CREATE OR REPLACE VIEW product_sales_summary AS
SELECT p.id   AS product_id,
       p.name AS product_name,
       COALESCE(SUM(oi.quantity), 0) AS total_qty_sold,
       COALESCE(SUM(oi.quantity * oi.unit_price), 0) AS total_revenue
FROM   products p
LEFT JOIN order_items oi ON oi.product_id = p.id
GROUP BY p.id, p.name;

CREATE MATERIALIZED VIEW daily_sales_summary AS
SELECT o.created_at::DATE AS sale_date,
       COUNT(*)           AS order_count,
       SUM(o.total)       AS daily_total
FROM   orders o
GROUP BY sale_date
ORDER BY sale_date;
