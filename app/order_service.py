from app.db import query, execute


def create_order(user_id):
    cur = execute(
        "INSERT INTO orders (user_id) VALUES (%s) RETURNING id", (user_id,)
    )
    return cur.fetchone()[0]


def add_order_item(order_id, product_id, quantity):
    price = query("SELECT price FROM products WHERE id = %s", (product_id,))
    if not price:
        raise ValueError(f"Product {product_id} not found")
    unit_price = price[0]["price"]
    execute(
        "INSERT INTO order_items (order_id, product_id, quantity, unit_price) "
        "VALUES (%s, %s, %s, %s)",
        (order_id, product_id, quantity, unit_price),
    )


def get_user_orders(user_id):
    return query(
        "SELECT id, total, status, created_at FROM orders WHERE user_id = %s",
        (user_id,),
    )


def get_product_sales():
    return query("SELECT * FROM product_sales_summary")


def get_user_spending():
    return query("SELECT * FROM user_total_spend")
