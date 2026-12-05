SELECT
    curricula.curriculum_id,
    curricula.programme_id,
    programmes.programme_name,
    programmes.provider,
    curricula.technology_track,
    curricula.module_name,
    curricula.topics,
    curricula.skills_acquired,
    curricula.source_url,
    curriculum_skills.skill_id,
    skills.skill_name

FROM {{ ref('stg_training_curricula') }} AS curricula

INNER JOIN {{ ref('stg_curriculum_skills') }} AS curriculum_skills
    ON curricula.curriculum_id = curriculum_skills.curriculum_id

INNER JOIN {{ ref('stg_skills') }} AS skills
    ON curriculum_skills.skill_id = skills.skill_id

INNER JOIN {{ ref('stg_training_programmes') }} AS programmes
    ON curricula.programme_id = programmes.programme_id