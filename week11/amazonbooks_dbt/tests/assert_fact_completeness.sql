SELECT r.rating_id
FROM {{ ref('stg_ratings') }} r
LEFT JOIN {{ ref('fact_rating') }} f ON f.rating_id = r.rating_id
WHERE f.rating_id IS NULL
