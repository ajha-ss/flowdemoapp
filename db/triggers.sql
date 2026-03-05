-- Recalculate order total when items change
CREATE OR REPLACE FUNCTION trg_update_order_total()
RETURNS TRIGGER AS $$
BEGIN
    UPDATE orders
       SET total = (SELECT COALESCE(SUM(quantity * unit_price), 0)
                      FROM order_items
                     WHERE order_id = NEW.order_id)
     WHERE id = NEW.order_id;
    RETURN NEW;
END;
$$ LANGUAGE plpgsql;

CREATE TRIGGER update_order_total
AFTER INSERT ON order_items
FOR EACH ROW EXECUTE FUNCTION trg_update_order_total();

-- Reduce inventory when an order item is inserted
CREATE OR REPLACE FUNCTION trg_reduce_inventory()
RETURNS TRIGGER AS $$
BEGIN
    UPDATE inventory
       SET quantity = quantity - NEW.quantity
     WHERE product_id = NEW.product_id;
    RETURN NEW;
END;
$$ LANGUAGE plpgsql;

CREATE TRIGGER reduce_inventory_after_order
AFTER INSERT ON order_items
FOR EACH ROW EXECUTE FUNCTION trg_reduce_inventory();
