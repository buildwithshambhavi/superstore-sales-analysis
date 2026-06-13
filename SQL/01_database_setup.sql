
CREATE DATABASE superstore_db;
USE superstore_db;

CREATE TABLE superstore (
    ship_mode VARCHAR(50),
    segment VARCHAR(50),
    country VARCHAR(50),
    city VARCHAR(100),
    state VARCHAR(100),
    postal_code INT,
    region VARCHAR(50),
    category VARCHAR(50),
    sub_category VARCHAR(50),
    sales DECIMAL(10,2),
    quantity INT,
    discount DECIMAL(4,2),
    profit DECIMAL(10,4)
);

SELECT COUNT(*) AS total_rows
FROM superstore;

SELECT * FROM superstore LIMIT 10;



