---
title: BookMyShow Database Design & SQL Assignment
---

# P1 - Entities, Attributes, and Table Structures

We need to design a database for BookMyShow to support listing theatres,
movies, and shows for a given date.

## 1. Theatre

  -----------------------------------------------------------------------
  Attribute               Type                    Notes
  ----------------------- ----------------------- -----------------------
  theatre_id              INT (PK)                Unique ID for theatre

  name                    VARCHAR(100)            Theatre name

  location                VARCHAR(100)            City/area
  -----------------------------------------------------------------------

## 2. Movie

  -----------------------------------------------------------------------
  Attribute               Type                    Notes
  ----------------------- ----------------------- -----------------------
  movie_id                INT (PK)                Unique ID for movie

  title                   VARCHAR(100)            Movie name

  language                VARCHAR(50)             Language of movie

  genre                   VARCHAR(50)             Genre of movie

  duration_mins           INT                     Length of movie in
                                                  minutes
  -----------------------------------------------------------------------

## 3. ShowDetails

  -----------------------------------------------------------------------
  Attribute               Type                    Notes
  ----------------------- ----------------------- -----------------------
  show_id                 INT (PK)                Unique ID for show

  movie_id                INT (FK)                References
                                                  Movie(movie_id)

  theatre_id              INT (FK)                References
                                                  Theatre(theatre_id)

  show_date               DATE                    Date of the show

  show_time               TIME                    Time of the show
  -----------------------------------------------------------------------

# SQL Queries to Create Tables

\-- Theatre Table\
CREATE TABLE Theatre (\
theatre_id INT PRIMARY KEY AUTO_INCREMENT,\
name VARCHAR(100) NOT NULL,\
location VARCHAR(100) NOT NULL\
);\
\
\-- Movie Table\
CREATE TABLE Movie (\
movie_id INT PRIMARY KEY AUTO_INCREMENT,\
title VARCHAR(100) NOT NULL,\
language VARCHAR(50),\
genre VARCHAR(50),\
duration_mins INT\
);\
\
\-- ShowDetails Table\
CREATE TABLE ShowDetails (\
show_id INT PRIMARY KEY AUTO_INCREMENT,\
movie_id INT,\
theatre_id INT,\
show_date DATE,\
show_time TIME,\
FOREIGN KEY (movie_id) REFERENCES Movie(movie_id),\
FOREIGN KEY (theatre_id) REFERENCES Theatre(theatre_id)\
);

# Sample Data

\-- Insert Theatres\
INSERT INTO Theatre (name, location) VALUES\
(\'PVR Cinemas\', \'Bangalore\'),\
(\'INOX\', \'Mumbai\');\
\
\-- Insert Movies\
INSERT INTO Movie (title, language, genre, duration_mins) VALUES\
(\'Inception\', \'English\', \'Sci-Fi\', 148),\
(\'3 Idiots\', \'Hindi\', \'Comedy-Drama\', 171);\
\
\-- Insert Shows\
INSERT INTO ShowDetails (movie_id, theatre_id, show_date, show_time)
VALUES\
(1, 1, \'2025-08-23\', \'18:30:00\'),\
(1, 1, \'2025-08-23\', \'21:30:00\'),\
(2, 1, \'2025-08-23\', \'15:00:00\'),\
(2, 2, \'2025-08-23\', \'20:00:00\');

# P2 - Query

List down all the shows on a given date at a given theatre along with
their respective show timings:

SELECT\
m.title AS movie_name,\
s.show_time\
FROM ShowDetails s\
JOIN Movie m ON s.movie_id = m.movie_id\
JOIN Theatre t ON s.theatre_id = t.theatre_id\
WHERE s.show_date = \'2025-08-23\'\
AND t.name = \'PVR Cinemas\';
