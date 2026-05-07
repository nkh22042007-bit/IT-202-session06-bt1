

CREATE DATABASE ex1;
USE ex1;

CREATE TABLE Bookings (
    booking_id INT PRIMARY KEY,
    city VARCHAR(50),
    total_price DECIMAL(18, 2),
    status VARCHAR(20)
);

INSERT INTO Bookings (booking_id, city, total_price, status) VALUES
(1, 'Đà Nẵng', 2000000, 'COMPLETED'),
(2, 'Đà Nẵng', 3000000, 'COMPLETED'),
(3, 'Nha Trang', 3000000, 'COMPLETED'),
(4, 'Nha Trang', 1000000, 'CANCELED'), 
(5, 'Hà Nội', 0, 'COMPLETED'),         
(6, 'TP.HCM', 5000000, 'COMPLETED');

SELECT 
    city, 
    SUM(total_price) AS revenue
FROM 
    Bookings
WHERE 
    status = 'COMPLETED'
GROUP BY 
    city
HAVING 
    SUM(total_price) > 0
ORDER BY 
    revenue DESC; 