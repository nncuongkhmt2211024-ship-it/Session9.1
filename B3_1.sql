CREATE TABLE Orders (
    order_id SERIAL PRIMARY KEY,
    customer_id INT NOT NULL,
    order_date DATE NOT NULL,
    total_amount NUMERIC(10, 2) NOT NULL
);

-- Chèn 1.000.000 dòng dữ liệu ngẫu nhiên
INSERT INTO Orders (customer_id, order_date, total_amount)
SELECT
    (random() * 10000)::INT,                     -- customer_id ngẫu nhiên từ 0 đến 10.000
    CURRENT_DATE - (random() * 365)::INT,        -- ngày ngẫu nhiên trong vòng 1 năm qua
    (random() * 1000)::NUMERIC(10, 2)            -- số tiền ngẫu nhiên từ 0 đến 1.000
FROM generate_series(1, 1000000);

EXPLAIN ANALYZE SELECT * FROM Orders WHERE customer_id = 500;
CREATE INDEX idx_orders_customer_id ON Orders(customer_id);
EXPLAIN ANALYZE SELECT * FROM Orders WHERE customer_id = 500;