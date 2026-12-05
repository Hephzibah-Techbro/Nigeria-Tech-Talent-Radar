SELECT
    skill_id,
    skill_name,
    COUNT(DISTINCT curriculum_id) AS curriculum_count,
    COUNT(DISTINCT programme_id) AS programme_count

FROM {{ ref('int_curriculum_skills') }}

GROUP BY
    skill_id,
    skill_name
