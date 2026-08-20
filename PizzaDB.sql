-- 1. Create and switch to the database
CREATE DATABASE PizzaDB;
GO

USE PizzaDB;
GO

-- 2. Create the tables
CREATE TABLE pizza_types (
    pizza_type_id VARCHAR(50) PRIMARY KEY,
    name VARCHAR(100),
    category VARCHAR(50)
);

CREATE TABLE pizzas (
    pizza_id VARCHAR(50) PRIMARY KEY,
    pizza_type_id VARCHAR(50),
    size VARCHAR(5),
    price DECIMAL(10,2),
    FOREIGN KEY (pizza_type_id) REFERENCES pizza_types(pizza_type_id)
);

CREATE TABLE orders (
    order_id INT PRIMARY KEY,
    order_date DATE,
    order_time TIME
);

CREATE TABLE order_details (
    order_details_id INT PRIMARY KEY,
    order_id INT,
    pizza_id VARCHAR(50),
    quantity INT,
    FOREIGN KEY (order_id) REFERENCES orders(order_id),
    FOREIGN KEY (pizza_id) REFERENCES pizzas(pizza_id)
);
GO

-- 3. Insert Data: Pizza Types
INSERT INTO pizza_types (pizza_type_id, name, category) VALUES
('bbq_ckn', 'The Barbecue Chicken Pizza', 'Chicken'),
('cali_ckn', 'The California Chicken Pizza', 'Chicken'),
('classic_dlx', 'The Classic Deluxe Pizza', 'Classic'),
('hawaiian', 'The Hawaiian Pizza', 'Classic'),
('pepperoni', 'The Pepperoni Pizza', 'Classic'),
('mexicana', 'The Mexicana Pizza', 'Veggie'),
('four_cheese', 'The Four Cheese Pizza', 'Veggie'),
('thai_ckn', 'The Thai Chicken Pizza', 'Chicken'),
('supreme', 'The Spicy Supreme Pizza', 'Supreme'),
('ital_supr', 'The Italian Supreme Pizza', 'Supreme');

-- 4. Insert Data: Pizzas (Sizes and Prices)
INSERT INTO pizzas (pizza_id, pizza_type_id, size, price) VALUES
('bbq_ckn_s', 'bbq_ckn', 'S', 12.75),
('bbq_ckn_m', 'bbq_ckn', 'M', 16.75),
('bbq_ckn_l', 'bbq_ckn', 'L', 20.75),
('classic_dlx_s', 'classic_dlx', 'S', 12.00),
('classic_dlx_m', 'classic_dlx', 'M', 16.00),
('classic_dlx_l', 'classic_dlx', 'L', 20.50),
('hawaiian_s', 'hawaiian', 'S', 10.50),
('hawaiian_m', 'hawaiian', 'M', 13.25),
('hawaiian_l', 'hawaiian', 'L', 16.50),
('pepperoni_s', 'pepperoni', 'S', 9.75),
('pepperoni_m', 'pepperoni', 'M', 12.50),
('pepperoni_l', 'pepperoni', 'L', 15.25),
('mexicana_s', 'mexicana', 'S', 12.00),
('mexicana_m', 'mexicana', 'M', 16.00),
('mexicana_l', 'mexicana', 'L', 20.25),
('four_cheese_m', 'four_cheese', 'M', 14.75),
('four_cheese_l', 'four_cheese', 'L', 18.50),
('thai_ckn_s', 'thai_ckn', 'S', 12.75),
('thai_ckn_m', 'thai_ckn', 'M', 16.75),
('thai_ckn_l', 'thai_ckn', 'L', 20.75),
('supreme_s', 'supreme', 'S', 12.50),
('supreme_m', 'supreme', 'M', 16.50),
('supreme_l', 'supreme', 'L', 20.75);

-- 5. Insert Data: Orders (Dates & Peak Times)
INSERT INTO orders (order_id, order_date, order_time) VALUES
(1, '2026-01-01', '11:38:15'),
(2, '2026-01-01', '12:15:30'),
(3, '2026-01-01', '12:45:00'),
(4, '2026-01-01', '13:02:10'),
(5, '2026-01-01', '14:20:45'),
(6, '2026-01-02', '18:10:00'),
(7, '2026-01-02', '18:45:20'),
(8, '2026-01-02', '19:15:10'),
(9, '2026-01-02', '19:50:00'),
(10, '2026-01-02', '20:30:15'),
(11, '2026-01-03', '12:10:00'),
(12, '2026-01-03', '13:00:22'),
(13, '2026-01-03', '18:30:00'),
(14, '2026-01-03', '19:00:45'),
(15, '2026-01-03', '21:15:00');

-- 6. Insert Data: Order Details (Line Items)
INSERT INTO order_details (order_details_id, order_id, pizza_id, quantity) VALUES
(1, 1, 'classic_dlx_m', 1),
(2, 2, 'bbq_ckn_l', 2),
(3, 2, 'pepperoni_m', 1),
(4, 3, 'thai_ckn_l', 1),
(5, 4, 'four_cheese_l', 1),
(6, 4, 'mexicana_m', 2),
(7, 5, 'hawaiian_s', 1),
(8, 6, 'supreme_l', 3),
(9, 7, 'bbq_ckn_m', 1),
(10, 7, 'pepperoni_l', 2),
(11, 8, 'thai_ckn_l', 2),
(12, 9, 'classic_dlx_l', 1),
(13, 9, 'mexicana_s', 1),
(14, 10, 'bbq_ckn_l', 1),
(15, 11, 'pepperoni_m', 2),
(16, 12, 'four_cheese_m', 1),
(17, 13, 'thai_ckn_m', 1),
(18, 13, 'supreme_s', 1),
(19, 14, 'bbq_ckn_l', 2),
(20, 15, 'hawaiian_l', 1);
GO