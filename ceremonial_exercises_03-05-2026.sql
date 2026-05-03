DROP DATABASE IF EXISTS cine_magic_db;
CREATE DATABASE IF NOT EXISTS cine_magic_db;
USE cine_magic_db;

CREATE TABLE movies (
    id INT PRIMARY KEY,
    title VARCHAR(255) NOT NULL,
    duration_minutes INT NOT NULL,
    age_restriction INT DEFAULT 0 CHECK (age_restriction IN (0, 13, 16, 18))
);

CREATE TABLE rooms (
    id INT PRIMARY KEY,
    name VARCHAR(100) NOT NULL,
    max_seats INT NOT NULL, 
    status VARCHAR(20) DEFAULT 'active' CHECK (status IN ('active', 'maintenance'))
);

CREATE TABLE showtimes (
    id INT PRIMARY KEY,
    movie_id INT,
    room_id INT,
    show_time DATETIME NOT NULL,
    ticket_price DECIMAL(10, 2) CHECK (ticket_price >= 0),
    FOREIGN KEY (movie_id) REFERENCES movies(id),
    FOREIGN KEY (room_id) REFERENCES rooms(id)
);

CREATE TABLE bookings (
    id INT PRIMARY KEY,
    showtime_id INT,
    customer_name VARCHAR(255) NOT NULL,
    phone VARCHAR(20),
    booking_date DATETIME DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (showtime_id) REFERENCES showtimes(id)
);

INSERT INTO movies (id, title, duration_minutes, age_restriction) VALUES
(1, 'Avengers: Endgame', 181, 13),
(2, 'The Lion King', 118, 0),
(3, 'John Wick: Chapter 4', 169, 18),
(4, 'Interstellar', 169, 13);

INSERT INTO rooms (id, name, max_seats, status) VALUES
(1, 'Phòng IMAX', 300, 'active'),
(2, 'Phòng Gold Class', 50, 'active'),
(3, 'Phòng Standard 01', 150, 'maintenance');

INSERT INTO showtimes (id, movie_id, room_id, show_time, ticket_price) VALUES
(1, 1, 1, '2024-05-01 18:00:00', 150000),
(2, 2, 2, '2024-05-01 10:00:00', 120000),
(3, 3, 1, '2024-05-01 21:00:00', 160000),
(4, 4, 2, '2024-05-02 14:00:00', 100000),
(5, 1, 2, '2024-05-02 19:30:00', 130000);

INSERT INTO bookings (id, showtime_id, customer_name, phone) VALUES
(1, 1, 'Nguyễn Văn A', '0901234567'),
(2, 1, 'Trần Thị B', '0912345678'),
(3, 2, 'Lê Văn C', '0923456789'),
(4, 3, 'Phạm Minh D', '0934567890'),
(5, 3, 'Hoàng Gia E', '0945678901'),
(6, 4, 'Đỗ Thanh F', '0956789012'),
(7, 4, 'Bùi Thị G', '0967890123'),
(8, 5, 'Vũ Văn H', '0978901234'),
(9, 5, 'Lý Tiểu K', '0989012345'),
(10, 2, 'Phan An L', '0987654321');

UPDATE rooms 
SET status = 'maintenance' 
WHERE id = 1;

UPDATE showtimes 
SET room_id = 2 
WHERE room_id = 1;

DELETE FROM bookings 
WHERE phone = '0987654321';

DELETE FROM bookings 
WHERE showtime_id IN (SELECT id FROM showtimes WHERE movie_id = 3);

DELETE FROM showtimes 
WHERE movie_id = 3;

DELETE FROM movies 
WHERE id = 3;

SELECT * 
FROM movies 
WHERE duration_minutes BETWEEN 90 AND 120;

SELECT * 
FROM movies 
WHERE duration_minutes BETWEEN 90 AND 120;

SELECT * 
FROM movies 
WHERE age_restriction = 18 
OR duration_minutes > 150;

SELECT * 
FROM movies 
WHERE age_restriction = 18 
OR duration_minutes > 150;