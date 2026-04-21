DROP DATABASE IF EXISTS Vdcb2;
CREATE DATABASE Vdcb2;
USE Vdcb2;

CREATE TABLE Rooms (
    id INT PRIMARY KEY,
    hotel_id INT NOT NULL,
    room_name VARCHAR(100) NOT NULL,
    price_per_night DECIMAL(10, 2)
);

INSERT INTO Rooms (id, hotel_id, room_name, price_per_night) 
VALUES 
	(1, 101, 'Standard Room', 500000),
	(2, 101, 'Deluxe Room', 800000),
	(3, 101, 'Suite Room', 1200000),
	(4, 102, 'Single Room', 300000),
	(5, 102, 'Double Room', 450000),
	(6, 103, 'Studio', 900000);

SELECT hotel_id, MIN(price_per_night) AS min_price
FROM Rooms
GROUP BY hotel_id;