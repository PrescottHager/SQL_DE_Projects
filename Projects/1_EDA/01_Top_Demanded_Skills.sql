/*
What are the most demanded skills for Data Engineers:
1. Identify top 10 skills with the highest demand
2. Focus on remote job postings
3. Determine most valuable skills for remote Data Engineering paths
*/

/* 
Join job_postings_fact, skills_dim and skills_job_dim on job_id, skill_id
    Limit to job_title_short = 'Data Engineer'
    Where job_work_from_home or job_remote IS TRUE
    Count distinct skill_id for DE roles
    Limit 10

*/
--1--
SELECT 
    sd.skills,
    COUNT(jpf.*) AS demand_count
FROM job_postings_fact AS jpf
INNER JOIN skills_job_dim AS sjd 
    ON jpf.job_id = sjd.job_id
INNER JOIN skills_dim sd 
    ON sjd.skill_id = sd.skill_id
WHERE
    jpf.job_title_short = 'Data Engineer' 
    AND jpf.job_work_from_home = True 
GROUP BY
    sd.skills
ORDER BY
    demand_count DESC
LIMIT 10;

SELECT 29221 / 17823

/* OUTPUT:
┌────────────┬──────────────┐
│   skills   │ demand_count │
│  varchar   │    int64     │
├────────────┼──────────────┤
│ sql        │        29221 │
│ python     │        28776 │
│ aws        │        17823 │
│ azure      │        14143 │
│ spark      │        12799 │
│ airflow    │         9996 │
│ snowflake  │         8639 │
│ databricks │         8183 │
│ java       │         7267 │
│ gcp        │         6446 │
└────────────┴──────────────┘
*/

/*
Results

SQL and Python are the most demanded skills for Data Engineers by a significant margin (40%). 

Other DE Skills:
airflow: apache workflow programming platform
snowflake: serverless managed platform for enterprise data
databricks: analytical managed platform
gcp: google cloud

Analysis

