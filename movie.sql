CREATE TABLE Movies ( 
    movie_id SERIAL PRIMARY KEY, 
    movie_name VARCHAR(100) NOT NULL, 
    genre VARCHAR(50), 
    duration_min INT CHECK (duration_min > 0) 
); 
 
-- Screens table 
CREATE TABLE Screens ( 
    screen_id SERIAL PRIMARY KEY, 
    screen_name VARCHAR(50) NOT NULL, 
    capacity INT CHECK (capacity > 0) 
); 
 
-- Shows table 
CREATE TABLE Shows ( 
    show_id SERIAL PRIMARY KEY, 
    movie_id INT NOT NULL REFERENCES Movies(movie_id) ON DELETE CASCADE, 
    screen_id INT NOT NULL REFERENCES Screens(screen_id) ON DELETE CASCADE, 
    show_time TIME NOT NULL, 
    show_date DATE NOT NULL 
); 
 
-- Bookings table 
CREATE TABLE Bookings ( 
    booking_id SERIAL PRIMARY KEY, 
    show_id INT NOT NULL REFERENCES Shows(show_id) ON DELETE CASCADE, 
    customer_name VARCHAR(100) NOT NULL, 
    seats_booked INT CHECK (seats_booked > 0) 
); 
 
-- Movies 
INSERT INTO Movies (movie_name, genre, duration_min) VALUES 
('Avengers: Endgame', 'Action', 181), 
('The Lion King', 'Animation', 118), 
('Inception', 'Sci-Fi', 148); 
 
-- Screens 
INSERT INTO Screens (screen_name, capacity) VALUES 
('Screen 1', 100), 
('Screen 2', 80), 
('Screen 3', 120); 
 
-- Shows 
INSERT INTO Shows (movie_id, screen_id, show_time, show_date) VALUES 
(1, 1, '10:00:00', '2025-10-06'), 
(1, 2, '14:00:00', '2025-10-06'), 
(2, 3, '12:00:00', '2025-10-06'), 
(3, 1, '16:00:00', '2025-10-06'); 
 
-- Bookings 
INSERT INTO Bookings (show_id, customer_name, seats_booked) VALUES 
(1, 'Arjun Kumar', 2), 
(1, 'Divya Sharma', 3), 
(2, 'Ravi Kumar', 1), 
(3, 'Meera Iyer', 4), 
(4, 'Karthik Nair', 2);




-- query 1
SELECT movie_name , genre 
FROM Movies;

-- query 2
SELECT * FROM Screens s
JOIN Shows h
ON s.screen_id = h.screen_id
WHERE s.screen_name = 'Screen 1';

-- query 3
SELECT s.show_id,COUNT(b.seats_booked) AS total_seats_booked
FROM Bookings b
JOIN Shows s
ON b.show_id = s.show_id
GROUP BY s.show_id;

-- query 4
SELECT b.customer_name,m.movie_name FROM Bookings b
JOIN Shows h
ON b.show_id = h.show_id
JOIN Movies m
ON h.movie_id = m.movie_id;

-- query 5
SELECT m.movie_name,COUNT(b.seats_booked) FROM Bookings b
JOIN Shows h
ON b.show_id = h.show_id
JOIN Movies m
ON h.movie_id = m.movie_id
GROUP BY m.movie_name;

-- query 6
SELECT * FROM Shows
WHERE show_date = '2025-10-06' AND show_time > '12:00:00';

-- query 7
UPDATE Shows
SET movie_id = (SELECT movie_id FROM Movies WHERE movie_name = 'The Lion King')
WHERE show_id = 4;

-- query 8
DELETE FROM Bookings
WHERE show_id = 2;

SELECT m.movie_name, COUNT(b.booking_id) AS total_bookings
FROM Bookings b
JOIN Shows s 
ON b.show_id = s.show_id
JOIN Movies m 
ON s.movie_id = m.movie_id
GROUP BY m.movie_name;

-- query 9
SELECT customer_name, seats_booked
FROM Bookings
ORDER BY seats_booked DESC
LIMIT 1;

