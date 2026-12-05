SELECT
    COALESCE(jobs.skill_id, training.skill_id) AS skill_id,
    COALESCE(jobs.skill_name, training.skill_name) AS skill_name,

    COALESCE(jobs.job_count, 0) AS job_count,
    COALESCE(training.curriculum_count, 0) AS curriculum_count,
    COALESCE(training.programme_count, 0) AS programme_count

FROM {{ ref('fct_job_skill_demand') }} AS jobs

FULL OUTER JOIN {{ ref('fct_curriculum_skill_coverage') }} AS training
    ON jobs.skill_id = training.skill_id