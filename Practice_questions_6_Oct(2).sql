create database cinema
-- Movies table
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

-- Task 1
-- List all movies and their genres.
SELECT movie_name, genre FROM movies

-- Task 2
-- Show all shows scheduled in Screen 1.
SELECT s.screen_name , shows.show_time, m.movie_name 
FROM screens s
JOIN shows ON s.screen_id = shows.screen_id
JOIN movies m ON m.movie_id = shows.movie_id
WHERE s.screen_name = 'Screen 1'

-- Task 3
-- Find the total seats booked for each show.
SELECT m.movie_name, s.show_time, b.seats_booked 
FROM movies m 
JOIN shows s ON m.movie_id = s.movie_id
JOIN bookings b ON s.show_id = b.show_id

-- Task 4
-- Display customer names along with the movie they booked.
SELECT b.customer_name, m.movie_name
FROM movies m 
JOIN shows s ON m.movie_id = s.movie_id
JOIN bookings b ON s.show_id = b.show_id

-- Task 5
-- Count the total number of bookings for each movie.
SELECT m.movie_name, SUM(b.seats_booked)
FROM movies m 
JOIN shows s ON m.movie_id = s.movie_id
JOIN bookings b ON s.show_id = b.show_id
GROUP BY m.movie_name;

-- Task 6
-- how all shows scheduled on 2025-10-06 after 12:00 PM.