create database bai4;
use bai4;


CREATE TABLE orders (
    order_id INT PRIMARY KEY AUTO_INCREMENT,
    customer_id INT NOT NULL,
    restaurant_id INT NOT NULL,
    driver_id INT NULL,
    status VARCHAR(50) NOT NULL,        
    reason VARCHAR(50) NULL,         
    total_amount DECIMAL(10,2) NOT NULL CHECK (total_amount >= 0),
    created_at DATETIME ,
    updated_at DATETIME
);

SELECT order_id, status, reason
FROM orders
WHERE reason IN (
  'KHACH_HUY',
  'QUAN_DONG_CUA',
  'KHONG_CO_TAI_XE',
  'BOM_HANG'
);
