CREATE TABLE books (
  book_id INTEGER PRIMARY KEY,
  title VARCHAR(120) NOT NULL,
  author VARCHAR(100),
  price DECIMAL(8, 2) NOT NULL
);

CREATE TABLE customers (
  customer_id INTEGER PRIMARY KEY,
  full_name VARCHAR(100) NOT NULL,
  email VARCHAR(120)
);

CREATE TABLE orders (
  order_id INTEGER PRIMARY KEY,
  customer_id INTEGER REFERENCES customers(customer_id),
  order_date DATE NOT NULL
);

CREATE TABLE order_items (
  order_id INTEGER REFERENCES orders(order_id),
  book_id INTEGER REFERENCES books(book_id),
  quantity INTEGER NOT NULL,
  PRIMARY KEY (order_id, book_id)
);

INSERT INTO books VALUES (1, 'Java Made Simple', 'R. Menon', 450), (2, 'SQL Practice', 'M. Shah', 350);
INSERT INTO customers VALUES (1, 'Diya Nair', 'diya@example.com');
INSERT INTO orders VALUES (1, 1, '2026-04-05');
INSERT INTO order_items VALUES (1, 1, 1), (1, 2, 2);

SELECT o.order_id, c.full_name, SUM(b.price * oi.quantity) AS order_total
FROM orders o
JOIN customers c ON c.customer_id = o.customer_id
JOIN order_items oi ON oi.order_id = o.order_id
JOIN books b ON b.book_id = oi.book_id
GROUP BY o.order_id, c.full_name;
