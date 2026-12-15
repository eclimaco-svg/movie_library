/* list.sql   BROWSE PAGE: every item in a table      (Part 4, Step 6 of the guide)
   Returns many rows. Must include a column named id: the page hides it
   and uses it to link each row to its detail page. Every other column
   is shown, with its alias as the column heading.
   Placeholders: none.

   The library version: projects/library_example/queries/list.sql
   Write your SQL below this comment. */

-- List each movie with its main information.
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
ORDER BY m.title;