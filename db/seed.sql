INSERT INTO users (email, name, metadata) VALUES
('alice@example.com',   'Alice Johnson', '{"tier":"gold"}'),
('bob@example.com',     'Bob Smith',     '{"tier":"silver"}'),
('carol@example.com',   'Carol White',   '{}'),
('dave@example.com',    'Dave Brown',    '{"tier":"gold"}'),
('eve@example.com',     'Eve Davis',     '{}');

INSERT INTO products (name, price, category) VALUES
('Mechanical Keyboard', 89.99, 'electronics'),
('USB-C Hub',           34.50, 'electronics'),
('Desk Lamp',           24.99, 'home'),
('Notebook Pack',        9.99, 'stationery'),
('Monitor Stand',       49.99, 'furniture');

INSERT INTO inventory (product_id, quantity) VALUES
(1, 50), (2, 120), (3, 75), (4, 200), (5, 30);

INSERT INTO orders (user_id, status) VALUES
(1, 'completed'),
(2, 'completed'),
(1, 'pending');

INSERT INTO order_items (order_id, product_id, quantity, unit_price) VALUES
(1, 1, 1, 89.99),
(1, 3, 2, 24.99),
(2, 2, 1, 34.50),
(2, 4, 3, 9.99),
(3, 5, 1, 49.99);

INSERT INTO payments (order_id, amount, method) VALUES
(1, 139.97, 'credit_card'),
(2, 64.47,  'paypal');

REFRESH MATERIALIZED VIEW daily_sales_summary;
