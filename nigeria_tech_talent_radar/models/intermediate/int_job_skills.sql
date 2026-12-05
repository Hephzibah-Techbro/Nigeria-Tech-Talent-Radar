
SELECT
    jobs.job_id,
    jobs.title AS job_title,
    jobs.hiring_firm,
    jobs.job_function,
    jobs.location,
    jobs.job_type,
    jobs.industry,
    jobs.salary,
    jobs.estimated_posting_date,
    jobs.date_estimated,
    jobs.collection_date,
    skills.skill_id,
    skills.skill_name

FROM {{ ref('stg_job_listings') }} AS jobs

INNER JOIN {{ ref('stg_job_skills') }} AS job_skills
    ON jobs.job_id = job_skills.job_id

INNER JOIN {{ ref('stg_skills') }} AS skills
    ON job_skills.skill_id = skills.skill_id
