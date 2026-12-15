/* search.sql   SEARCH PAGE: rows that match what the visitor typed      (Part 4, Step 9 of the guide)
   Returns many rows, with a column named id, just like list.sql.
   Placeholders:  :term   the words typed in the search box
   '%' || :term || '%' glues a % on each side of the search words, so
   LIKE finds them anywhere in the text. || is how SQLite joins text
   (MySQL uses CONCAT). In SQLite, LIKE ignores upper and lower case.
   The words go in through the :term placeholder, never pasted into the
   SQL itself. That is what keeps the search safe from SQL injection.

   The library version: projects/library_example/queries/search.sql
   Write your SQL below this comment. */

-- Search movies by title, director, or genre.
SELECT
    m.movie_id AS id,
    m.title AS "Title",
    d.director_name AS "Director",
    g.genre_name AS "Genre",
    m.release_year AS "Release Year"
FROM movies AS m
JOIN directors AS d
    ON m.director_id = d.director_id
JOIN genres AS g
    ON m.genre_id = g.genre_id
WHERE m.title LIKE '%' || :term || '%'
   OR d.director_name LIKE '%' || :term || '%'
   OR g.genre_name LIKE '%' || :term || '%'
ORDER BY m.title;