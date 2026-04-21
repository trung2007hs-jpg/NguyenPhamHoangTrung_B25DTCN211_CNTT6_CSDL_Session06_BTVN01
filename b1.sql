CREATE DATABASE revenueManagement;
USE revenueManagement;

CREATE TABLE Bookings (
    booking_id INT PRIMARY KEY AUTO_INCREMENT,
    city VARCHAR(100),
    total_price DECIMAL(10,2),
    status VARCHAR(50)
);

INSERT INTO Bookings (city, total_price, status) VALUES
('Da Nang', 5, 'COMPLETED'),
('Da Nang', 6, 'COMPLETED'),
('Nha Trang', 3, 'COMPLETED'),
('Nha Trang', 2, 'CANCELLED'),
('Ha Noi', 10, 'COMPLETED'),
('Ha Noi', 1, 'COMPLETED');

-- Query đúng
SELECT city, SUM(total_price) AS revenue
FROM Bookings
WHERE status = 'COMPLETED'
GROUP BY city
HAVING SUM(total_price) > 9;