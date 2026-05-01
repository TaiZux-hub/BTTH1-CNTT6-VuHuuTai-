DROP DATABASE IF EXISTS cinema_db;
CREATE DATABASE cinema_db;
USE cinema_db;

CREATE TABLE movies (
    id INT AUTO_INCREMENT PRIMARY KEY,
    title VARCHAR(255) NOT NULL,
    duration_minutes INT NOT NULL,
    
    age_restriction INT DEFAULT 0,
    
    CONSTRAINT chk_age_restriction 
    CHECK (age_restriction IN (0, 13, 16, 18))
);

CREATE TABLE rooms (
    id INT AUTO_INCREMENT PRIMARY KEY,
    name VARCHAR(100) NOT NULL,
    max_seats INT NOT NULL,

    status ENUM('active', 'maintenance') DEFAULT 'active',
    
    CONSTRAINT chk_max_seats 
    CHECK (max_seats > 0)
);

CREATE TABLE showtimes (
    id INT AUTO_INCREMENT PRIMARY KEY,
    movie_id INT NOT NULL,
    room_id INT NOT NULL,
    show_time DATETIME NOT NULL,
    
    ticket_price DECIMAL(10,2) NOT NULL,
    
    CONSTRAINT chk_ticket_price 
    CHECK (ticket_price >= 0),
    
    CONSTRAINT fk_showtime_movie
    FOREIGN KEY (movie_id) REFERENCES movies(id)
        ON DELETE CASCADE
        ON UPDATE CASCADE,

    CONSTRAINT fk_showtime_room
    FOREIGN KEY (room_id) REFERENCES rooms(id)
        ON DELETE CASCADE
        ON UPDATE CASCADE
);

CREATE TABLE bookings (
    id INT AUTO_INCREMENT PRIMARY KEY,
    showtime_id INT NOT NULL,
    customer_name VARCHAR(255) NOT NULL,
    phone VARCHAR(20) NOT NULL,
    
    booking_date DATETIME DEFAULT CURRENT_TIMESTAMP,

    CONSTRAINT fk_booking_showtime
    FOREIGN KEY (showtime_id) REFERENCES showtimes(id)
        ON DELETE CASCADE
        ON UPDATE CASCADE
);