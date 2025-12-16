{% macro generate_film_ratings() %}

WITH films_with_ratings AS (
    SELECT
        f.film_id,
        f.title,
        f.release_date,
        f.price,
        f.rating,
        f.user_rating,
        {{ generate_ratings()}}
    FROM {{ ref('films') }} f
),

films_with_actors AS (
    SELECT
        f.film_id,
        f.title,
        STRING_AGG(a.actor_name, ', ') AS actors
    FROM {{ ref('films') }} f
    LEFT JOIN {{ ref('film_actors') }} fa ON f.film_id = fa.film_id
    LEFT JOIN {{ ref('actors') }} a ON fa.actor_id = a.actor_id
    GROUP BY f.film_id, f.title
)

SELECT
    fwr.film_id,
    fwr.title,
    fwr.release_date,
    fwr.price,
    fwr.rating,
    fwr.user_rating,
    fwr.rating_category,
    fwa.actors
FROM films_with_ratings fwr
LEFT JOIN films_with_actors fwa ON fwr.film_id = fwa.film_id

{% endmacro%}