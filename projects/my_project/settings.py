# YOUR project's names and labels. Fill these in during Part 4, Step 2 of
# the guide (docs/04-write-your-sql.md). Change only the text inside the
# quotes. projects/library_example/settings.py shows every one filled in.

SITE_NAME = "Movie Library"            # the name at the top of every page
TAGLINE = "Explore Avengers, Sonic, and Marvel Movies."
ICON = "film"                            # any icon name from icons.getbootstrap.com

YOUR_NAME = "Emanuel Climaco"
COURSE = "CIS 4720"                          # or CIS 2020
GITHUB_URL = "https://github.com/eclimaco-svg/movie_library"                              # your repository address, once you have one

# What one row on the Browse page is called, for example "recipe" and "recipes"
ITEM = "movie"
ITEMS = "movies"

BROWSE_TITLE = "All movies"
BROWSE_INTRO = "Browse the movie collection and select a title for more details."

DETAIL_RELATED_TITLE = "No reviews have been added yet."
DETAIL_RELATED_EMPTY = "Search by title,director, or genre."

SEARCH_HINT = "Search by name"

REPORT_TITLE = "Movies by Director"
REPORT_INTRO = "The report compares movie totals and average ratings by director."

ADD_TITLE = "Add movie"

# One entry for each box on the Add page, in the order they should appear.
# The name must match a placeholder in queries/add.sql (name "title" fills
# :title). Leave this list empty until you reach Step 11 of Part 4.
#
#   type "text"    a text box
#   type "number"  a number box
#   type "date"    a date picker, saved as YYYY-MM-DD
#   type "select"  a dropdown, filled by the query file named in "options"
#
# Example, from the library:
#   ADD_FORM = [
#       {"name": "title", "label": "Title", "type": "text", "required": True},
#       {"name": "author_id", "label": "Author", "type": "select",
#        "options": "queries/add_options.sql", "required": True},
#       {"name": "pages", "label": "Pages", "type": "number"},
#   ]
ADD_FORM = [
    {"name": "title", "label": "Title", "type": "text", "required": True},
    {"name": "release_year", "label": "Release Year", "type": "number", "required": True},
    {"name": "runtime_minutes", "label": "Runtime Minutes", "type": "number", "required": True},
    {"name": "director_id", "label": "Director", "type": "select",
     "options": "queries/add_options.sql", "required": True},
    {"name": "genre_id", "label": "Genre", "type": "select",
     "options": "queries/genre_options.sql", "required": True},
]
