CREATE OR REPLACE FUNCTION get_user_order_count(p_user_id INT)
RETURNS INT AS $$
DECLARE
    cnt INT;
BEGIN
    SELECT COUNT(*) INTO cnt FROM orders WHERE user_id = p_user_id;
    RETURN cnt;
END;
$$ LANGUAGE plpgsql;

CREATE OR REPLACE FUNCTION calculate_order_total(p_order_id INT)
RETURNS NUMERIC AS $$
DECLARE
    total NUMERIC;
BEGIN
    SELECT COALESCE(SUM(quantity * unit_price), 0)
      INTO total
      FROM order_items
     WHERE order_id = p_order_id;
    RETURN total;
END;
$$ LANGUAGE plpgsql;
