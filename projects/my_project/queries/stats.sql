/* stats.sql   HOME PAGE: the numbers across the top      (Part 4, Step 5 of the guide)
   Returns ONE row. Each column becomes one number on the page, and the
   column's alias (the name after AS, in double quotes) is its label.
   Placeholders: none.
   Each number comes from its own small SELECT inside parentheses,
   called a subquery.

   The library version: projects/library_example/queries/stats.sql
   Write your SQL below this comment. */

-- Show basic information about the movie database.
SELECT
    (SELECT COUNT(*) FROM movies) AS "Movies",
    (SELECT COUNT(*) FROM directors) AS "Directors",
    (SELECT COUNT(*) FROM genres) AS "Genres",
    (SELECT ROUND(AVG(rating), 1) FROM reviews) AS "Average Rating";