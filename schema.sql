-- BookMyShow Database Schema and Sample Data

-- Drop existing tables if they exist
DROP TABLE IF EXISTS ShowDetails;
DROP TABLE IF EXISTS Movie;
DROP TABLE IF EXISTS Theatre;

-- Theatre Table
CREATE TABLE Theatre (
    theatre_id INT PRIMARY KEY AUTO_INCREMENT,
    name VARCHAR(100) NOT NULL,
    location VARCHAR(100) NOT NULL
);

-- Movie Table
CREATE TABLE Movie (
    movie_id INT PRIMARY KEY AUTO_INCREMENT,
    title VARCHAR(100) NOT NULL,
    language VARCHAR(50),
    genre VARCHAR(50),
    duration_mins INT
);

-- ShowDetails Table
CREATE TABLE ShowDetails (
    show_id INT PRIMARY KEY AUTO_INCREMENT,
    movie_id INT,
    theatre_id INT,
    show_date DATE,
    show_time TIME,
    FOREIGN KEY (movie_id) REFERENCES Movie(movie_id),
    FOREIGN KEY (theatre_id) REFERENCES Theatre(theatre_id)
);

-- Insert Theatres
INSERT INTO Theatre (name, location) VALUES
('PVR Cinemas', 'Bangalore'),
('INOX', 'Mumbai');

-- Insert Movies
INSERT INTO Movie (title, language, genre, duration_mins) VALUES
('Inception', 'English', 'Sci-Fi', 148),
('3 Idiots', 'Hindi', 'Comedy-Drama', 171);

-- Insert Shows
INSERT INTO ShowDetails (movie_id, theatre_id, show_date, show_time) VALUES
(1, 1, '2025-08-23', '18:30:00'),
(1, 1, '2025-08-23', '21:30:00'),
(2, 1, '2025-08-23', '15:00:00'),
(2, 2, '2025-08-23', '20:00:00');

-- P2 Query Example
-- List all shows on a given date at a given theatre
SELECT 
    m.title AS movie_name,
    s.show_time
FROM ShowDetails s
JOIN Movie m ON s.movie_id = m.movie_id
JOIN Theatre t ON s.theatre_id = t.theatre_id
WHERE s.show_date = '2025-08-23'
  AND t.name = 'PVR Cinemas';
