/* ==========================================================================
   schema.sql   YOUR TABLES                        (Part 4, Step 3 of the guide)
   The app runs this file first, every time it starts.

   Requirements
     * At least 3 tables, in third normal form.
     * Every table has a primary key:      some_id INTEGER PRIMARY KEY
     * At least 2 foreign keys linking the tables:
           FOREIGN KEY (author_id) REFERENCES authors(author_id)
     * Parent tables first. A table can only point at a table created
       above it.
     * CIS 4720 also: at least one CREATE VIEW and one CREATE TRIGGER,
       added at the bottom of this file in Part 4, Step 12.

   SQLite notes, if you are used to MySQL
     * INTEGER PRIMARY KEY numbers the rows for you. No AUTO_INCREMENT.
     * Use TEXT for words and dates (dates as 'YYYY-MM-DD'), INTEGER for
       whole numbers, REAL for decimals.
     * End every statement with a semicolon.

   Look at projects/library_example/schema.sql for a finished example.
   Write your CREATE TABLE statements below this line.
   ========================================================================== */

-- Keep one record for every movie director.
CREATE TABLE directors (
    director_id INTEGER PRIMARY KEY,
    director_name TEXT NOT NULL,
    birth_year INTEGER
);

-- Store each genre separately so genre names are not repeated.
CREATE TABLE genres (
    genre_id INTEGER PRIMARY KEY,
    genre_name TEXT NOT NULL UNIQUE
);

-- Describe each movie and connect it to its director and genre.
CREATE TABLE movies (
    movie_id INTEGER PRIMARY KEY,
    title TEXT NOT NULL,
    release_year INTEGER NOT NULL,
    runtime_minutes INTEGER NOT NULL,
    director_id INTEGER NOT NULL,
    genre_id INTEGER NOT NULL,
    FOREIGN KEY (director_id) REFERENCES directors (director_id),
    FOREIGN KEY (genre_id) REFERENCES genres (genre_id)
);

-- Record reviews that belong to specific movies.
CREATE TABLE reviews (
    review_id INTEGER PRIMARY KEY,
    movie_id INTEGER NOT NULL,
    reviewer_name TEXT NOT NULL,
    rating INTEGER NOT NULL,
    review_text TEXT NOT NULL,
    review_date TEXT NOT NULL,
    FOREIGN KEY (movie_id) REFERENCES movies (movie_id)
);

-- Build a reusable summary containing ratings and review totals.
CREATE VIEW movie_summary AS
SELECT
    m.movie_id,
    m.title,
    d.director_name,
    g.genre_name,
    COUNT(r.review_id) AS review_count,
    ROUND(AVG(r.rating), 1) AS average_rating
FROM movies AS m
JOIN directors AS d
    ON m.director_id = d.director_id
JOIN genres AS g
    ON m.genre_id = g.genre_id
LEFT JOIN reviews AS r
    ON m.movie_id = r.movie_id
GROUP BY
    m.movie_id,
    m.title,
    d.director_name,
    g.genre_name;

-- Stop users from entering a release year outside the valid movie timeline.
CREATE TRIGGER validate_review_rating
BEFORE INSERT ON reviews
WHEN NEW.rating < 1
     OR NEW.rating > 5
BEGIN
    SELECT RAISE(ABORT, 'Rating must be between 1 and 5.');
END;