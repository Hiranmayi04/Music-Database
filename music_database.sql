-- Create Database
CREATE DATABASE MusicDB;
USE MusicDB;

-- Artist Table
CREATE TABLE Artist (
    artist_id INT PRIMARY KEY AUTO_INCREMENT,
    name VARCHAR(100) NOT NULL,
    genre VARCHAR(50)
);

-- Album Table
CREATE TABLE Album (
    album_id INT PRIMARY KEY AUTO_INCREMENT,
    title VARCHAR(100) NOT NULL,
    artist_id INT,
    release_year INT,
    FOREIGN KEY (artist_id) REFERENCES Artist(artist_id)
);

-- Song Table
CREATE TABLE Song (
    song_id INT PRIMARY KEY AUTO_INCREMENT,
    title VARCHAR(100) NOT NULL,
    album_id INT,
    duration INT, -- in seconds
    FOREIGN KEY (album_id) REFERENCES Album(album_id)
);

-- Insert Sample Data
INSERT INTO Artist (name, genre) VALUES
('Arijit Singh', 'Bollywood'),
('Taylor Swift', 'Pop');

INSERT INTO Album (title, artist_id, release_year) VALUES
('Aashiqui 2', 1, 2013),
('1989', 2, 2014);

INSERT INTO Song (title, album_id, duration) VALUES
('Tum Hi Ho', 1, 270),
('Blank Space', 2, 231);

-- Sample Queries
-- Get all songs with album and artist
SELECT s.title AS Song, a.title AS Album, ar.name AS Artist
FROM Song s
JOIN Album a ON s.album_id = a.album_id
JOIN Artist ar ON a.artist_id = ar.artist_id;

-- Find songs longer than 4 minutes
SELECT * FROM Song WHERE duration > 240;
