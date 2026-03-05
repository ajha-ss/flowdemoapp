from app.db import query
from app.order_service import (
    create_order,
    add_order_item,
    get_user_spending,
    get_product_sales,
)


def list_users():
    print("\n--- Users ---")
    for u in query("SELECT id, name, email FROM users"):
        print(f"  {u['id']}: {u['name']} <{u['email']}>")


def demo_create_order():
    print("\n--- Creating order for user 3 ---")
    order_id = create_order(user_id=3)
    add_order_item(order_id, product_id=1, quantity=2)
    add_order_item(order_id, product_id=4, quantity=5)
    print(f"  Order #{order_id} created with 2 items")


def show_spending():
    print("\n--- User Total Spend ---")
    for row in get_user_spending():
        print(f"  {row['name']}: ${row['total_spent']:.2f}")


def show_product_sales():
    print("\n--- Product Sales Summary ---")
    for row in get_product_sales():
        print(f"  {row['product_name']}: {row['total_qty_sold']} sold, ${row['total_revenue']:.2f} revenue")


if __name__ == "__main__":
    list_users()
    demo_create_order()
    show_spending()
    show_product_sales()
