/* report.sql   REPORT PAGE: a summary with GROUP BY      (Part 4, Step 10 of the guide)
   Returns one row per group. If the LAST column is a number, the page
   also draws a bar for it, so put the number you want to compare last.
   Placeholders: none.

   The library version: projects/library_example/queries/report.sql
   Write your SQL below this comment. */

-- Show movie ratings by director.
SELECT
    director_name AS "Director",
    COUNT(*) AS "Movies",
    ROUND(AVG(average_rating), 1) AS "Average Rating"
FROM movie_summary
GROUP BY director_name
ORDER BY "Average Rating" DESC;