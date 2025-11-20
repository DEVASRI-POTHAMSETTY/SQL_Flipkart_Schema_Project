
-- customers table
CREATE TABLE customers (
    customer_id INTEGER PRIMARY KEY,
    customer_name VARCHAR(35),
    state VARCHAR(25)
);
-- products table
CREATE TABLE products (
    product_id INTEGER PRIMARY KEY,
    product_name VARCHAR(45),
    price DOUBLE PRECISION,
    cogs DOUBLE PRECISION,
    category VARCHAR(25),
    brand VARCHAR(25)
);
-- sales table
CREATE TABLE sales (
    order_id INTEGER PRIMARY KEY,
    order_date DATE,
    customer_id INTEGER,
    order_status VARCHAR(25),
    product_id INTEGER,
    quantity INTEGER,
    price_per_unit DOUBLE PRECISION,
    FOREIGN KEY (customer_id) REFERENCES customers(customer_id),
    FOREIGN KEY (product_id) REFERENCES products(product_id)
);
CREATE TABLE shippings (
    shipping_id INTEGER PRIMARY KEY,
    order_id INTEGER,
    shipping_date DATE,
    return_date DATE,
    shipping_providers VARCHAR(55),
    delivery_status VARCHAR(55),
    FOREIGN KEY (order_id) REFERENCES sales(order_id)
);
-- payments table
CREATE TABLE payments (
    payment_id INTEGER PRIMARY KEY,
    order_id INTEGER,
    payment_date DATE,
    payment_status VARCHAR(55),
    FOREIGN KEY (order_id) REFERENCES sales(order_id)
);
select * from sales;



