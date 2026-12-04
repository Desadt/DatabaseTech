SELECT u.user_id, u.first_name, u.last_name, u.age, u.gender,
    CASE WHEN u.age < 30 THEN '18–29'
         WHEN u.age < 45 THEN '30–44'
         WHEN u.age < 60 THEN '45–59'
         WHEN u.age < 75 THEN '60–74'
         ELSE '75+' END AS age_group,
    o.occupation_name AS occupation, e.education_name AS education
FROM {{ ref('stg_users') }} u
JOIN {{ ref('stg_occupations') }} o ON o.occupation_id = u.occupation_id
JOIN {{ ref('stg_education_levels') }} e ON e.education_id = u.education_id
