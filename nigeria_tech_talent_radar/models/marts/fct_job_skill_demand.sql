
SELECT
    skill_id,
    skill_name,
    COUNT(DISTINCT job_id) AS job_count

FROM {{ ref('int_job_skills') }}

GROUP BY
    skill_id,
    skill_name