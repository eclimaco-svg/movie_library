/* detail.sql   DETAIL PAGE: one item, everything about it      (Part 4, Step 7 of the guide)
   Returns ONE row (or none, if the id does not exist). The first column
   after id becomes the page heading; every other column is listed below
   it with its alias as the label.
   Placeholders:  :id   the id of the row that was clicked

   The library version: projects/library_example/queries/detail.sql
   Write your SQL below this comment. */
-- Show complete information for the selected movie.
SELECT
    m.movie_id AS id,
    m.title AS "Title",
    d.director_name AS "Director",
    g.genre_name AS "Genre",
    m.release_year AS "Release Year",
    m.runtime_minutes AS "Runtime Minutes"
FROM movies AS m
JOIN directors AS d
    ON m.director_id = d.director_id
JOIN genres AS g
    ON m.genre_id = g.genre_id
WHERE m.movie_id = :id;
