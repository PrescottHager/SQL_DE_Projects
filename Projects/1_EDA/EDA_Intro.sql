SELECT DISTINCT
    job_title_short
FROM
    job_postings_fact;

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
--0--
SELECT
    *
FROM job_postings_fact AS jpf
INNER JOIN skills_job_dim AS sjd
    ON jpf.job_id = sjd.job_id
INNER JOIN skills_dim AS sd
    ON sjd.skill_id = sd.skiLl_id
LIMIT 10;

/*
┌────────┬────────────┬───────────────────┬─────────────────────────────┬───┬────────┬──────────┬─────────┬─────────────┐
│ job_id │ company_id │  job_title_short  │          job_title          │ … │ job_id │ skill_id │ skills  │    type     │
│ int32  │   int32    │      varchar      │           varchar           │ … │ int32  │  int32   │ varchar │   varchar   │
├────────┼────────────┼───────────────────┼─────────────────────────────┼───┼────────┼──────────┼─────────┼─────────────┤
│ 463583 │      52233 │ Software Engineer │ Senior Software Engineer (… │ … │ 463583 │       17 │ mongodb │ programming │
│ 463583 │      52233 │ Software Engineer │ Senior Software Engineer (… │ … │ 463583 │       59 │ mongodb │ databases   │
│ 463584 │      32253 │ Software Engineer │ Senior Project Software En… │ … │ 463584 │       14 │ c#      │ programming │
│ 463584 │      32253 │ Software Engineer │ Senior Project Software En… │ … │ 463584 │       38 │ vb.net  │ programming │
│ 463584 │      32253 │ Software Engineer │ Senior Project Software En… │ … │ 463584 │        0 │ sql     │ programming │
│ 463586 │     104960 │ Data Analyst      │ Data analyst                │ … │ 463586 │        0 │ sql     │ programming │
│ 463587 │     463587 │ Data Analyst      │ Data Analyst Associate - 2… │ … │ 463587 │        0 │ sql     │ programming │
│ 463588 │      83401 │ Data Analyst      │ bioinformatics data analyst │ … │ 463588 │        2 │ r       │ programming │
│ 463588 │      83401 │ Data Analyst      │ bioinformatics data analyst │ … │ 463588 │        0 │ sql     │ programming │
│ 463591 │       5016 │ Data Analyst      │ Data Analyst, Enforcement   │ … │ 463591 │        1 │ python  │ programming │
└────────┴────────────┴───────────────────┴─────────────────────────────┴───┴────────┴──────────┴─────────┴─────────────┘
  10 rows                             use .last to show entire result                              21 columns (8 shown)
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

SELECT *
FROM job_postings_fact AS jpf
LIMIT 25;

-- MySQL / PostgreSQL / SQL Server (information_schema)
-- Warehouse structure for Readme: --
SELECT column_name
FROM information_schema.columns
WHERE table_name = 'job_postings_fact'
ORDER BY ordinal_position;

SELECT column_name
FROM information_schema.columns
WHERE table_name = 'company_dim'
ORDER BY ordinal_position;

SELECT column_name
FROM information_schema.columns
WHERE table_name = 'skills_dim'
ORDER BY ordinal_position;

SELECT column_name
FROM information_schema.columns
WHERE table_name = 'skills_job_dim'
ORDER BY ordinal_position;

-- easier: --
DESCRIBE job_postings_fact;
DESCRIBE company_dim;
