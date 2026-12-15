/* ==========================================================================
   seed.sql   YOUR SAMPLE ROWS                     (Part 4, Step 4 of the guide)
   The app runs this right after schema.sql, every time it starts. This is
   the data your site shows, so make it realistic.

   Requirements
     * At least 10 rows in every table.
     * Parent rows first: a row must exist before a foreign key points at it.
     * Text and dates go in single quotes: 'Ana Lopez', '2026-03-15'.
       Numbers and NULL do not.
     * A name with an apostrophe doubles it: 'O''Brien'.

   One INSERT can add many rows, separated by commas:
       INSERT INTO authors (author_id, name) VALUES
           (1, 'Jane Austen'),
           (2, 'Mary Shelley');

   Look at projects/library_example/seed.sql for a finished example.
   Write your INSERT statements below this line.
   ========================================================================== */
-- List the directors represented in the movie collection.
INSERT INTO directors (
    director_id,
    director_name,
    birth_year
) VALUES
    (1, 'Joss Whedon', 1964),
    (2, 'Anthony and Joe Russo', NULL),
    (3, 'Jeff Fowler', 1978),
    (4, 'Jon Favreau', 1966),
    (5, 'James Gunn', 1970),
    (6, 'Ryan Coogler', 1986),
    (7, 'Patty Jenkins', 1971),
    (8, 'Taika Waititi', 1975),
    (9, 'Peyton Reed', 1964),
    (10, 'Destin Daniel Cretton', 1978);

-- Define the categories used to classify the films.
INSERT INTO genres (
    genre_id,
    genre_name
) VALUES
    (1, 'Action'),
    (2, 'Science Fiction'),
    (3, 'Adventure'),
    (4, 'Superhero'),
    (5, 'Family'),
    (6, 'Comedy'),
    (7, 'Fantasy'),
    (8, 'Technology'),
    (9, 'Space Adventure'),
    (10, 'Drama');

-- Load the selected Avengers, Sonic, and Marvel titles.
INSERT INTO movies (
    movie_id,
    title,
    release_year,
    runtime_minutes,
    director_id,
    genre_id
) VALUES
    (1, 'The Avengers', 2012, 143, 1, 1),
    (2, 'Avengers: Age of Ultron', 2015, 141, 1, 2),
    (3, 'Avengers: Infinity War', 2018, 149, 2, 3),
    (4, 'Avengers: Endgame', 2019, 181, 2, 4),
    (5, 'Sonic the Hedgehog', 2020, 99, 3, 5),
    (6, 'Sonic the Hedgehog 2', 2022, 122, 3, 6),
    (7, 'Sonic the Hedgehog 3', 2024, 110, 3, 7),
    (8, 'Iron Man', 2008, 126, 4, 8),
    (9, 'Guardians of the Galaxy', 2014, 121, 5, 9),
    (10, 'Black Panther', 2018, 134, 6, 10);

-- Add student-created feedback for the movie detail pages.
INSERT INTO reviews (
    review_id,
    movie_id,
    reviewer_name,
    rating,
    review_text,
    review_date
) VALUES
    (1, 1, 'Jordan Lee', 5, 'A strong superhero team-up with plenty of humor.', '2026-01-15'),
    (2, 2, 'Maya Patel', 4, 'The action scenes are exciting and the story expands the team.', '2026-01-22'),
    (3, 3, 'Chris Morgan', 5, 'A dramatic adventure with impressive visual effects.', '2026-02-03'),
    (4, 4, 'Taylor Green', 5, 'An emotional conclusion with memorable character moments.', '2026-02-10'),
    (5, 5, 'Riley Adams', 4, 'A fun family movie with a charming lead character.', '2026-02-18'),
    (6, 6, 'Casey Rivera', 4, 'The humor and action work well together.', '2026-02-25'),
    (7, 7, 'Morgan Wells', 5, 'An entertaining fantasy adventure with energetic performances.', '2026-03-04'),
    (8, 8, 'Alex Carter', 5, 'A great origin story with an engaging main character.', '2026-03-12'),
    (9, 9, 'Jamie Brooks', 4, 'A colorful space adventure with a memorable group of heroes.', '2026-03-20'),
    (10, 10, 'Sam Taylor', 5, 'A powerful story with excellent world-building.', '2026-03-28');
