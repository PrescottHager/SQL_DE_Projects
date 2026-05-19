# Skill Demand Distribution: Labor Market Analysis of Data Engineering Roles in 2026 (Worldwide EDA)

![Project Overview Graphic](../1_EDA/Graphics/LB_Warehous.jpg)  

## Executive Summary
A Stanford study published in 2025 
([Shao, et al](https://futureofwork.saltlab.stanford.edu/)) explored the rapidly diverging interests of AI developers and consumers.
![Stanford Grid Diagram](../1_EDA/Graphics/Stanford_Venn.jpg)

 This will come as no surprise to anyone familiar with development, design or management of products, clients, corporations or communications.  

![Tree Swing Product Development](../1_EDA/Graphics/tree_swing.jpg)

To prevent this same miscommunication between HR Departments and talented individuals worldwide, aggregate data was analyzed to accurately determine how individual skill are represented in Data Engineering and Development. This project was designed to provide actionable information for both hiring executives and job seekers on the skills HR departments actively recruit and the current commensurate compensation. 

### Project Scope
- **Project scope**: Designed 3 analytical queries to answer key questions about the data engineering job market.
- **Data modeling**: Multi-table joins across fact and dimension tables to extract information.
- **Analytics**: Aggregated, filtered and sorted to find top skills by demand, salary, and overall value.
- **Outcomes**: Actionable insights on SQL/Python dominance, cloud trends, and salary patterns.  

### Analytics
The following queries are aggregated, filtered and sorted to determine:

1. [Top_Skills_Demand (Top 10 Skills by Demand)](C:\Users\spino\OneDrive\Desktop\Data\SQL_Data_Engineering\1_Basics\Projects\1_EDA\01_Top_Demanded_Skills.sql)
2. [Top_Skills_Salary (Highest Median Salary by Skill)](C:\Users\spino\OneDrive\Desktop\Data\SQL_Data_Engineering\1_Basics\Projects\1_EDA\02_Top_Paying_skills.sql)
3. [Optimal_Skills_Salary (Top 25 Skills by Demand, Salary)](C:\Users\spino\OneDrive\Desktop\Data\SQL_Data_Engineering\1_Basics\Projects\1_EDA\03_Optimal_Skills.sql)


## Overview

To better understand the challenges facing hiring executives as well as candidates data was collected and analyzed from current global job posting data to determine:

- MOST DEMANDED: Which posted skills are most demanded for Data Engineers?  
- HIGHEST PAID: Which skills command the highest salaries amongst Data Engineers?  
- GENERAL VALUE: What are the optimal skills required to maximize both current demand and compensation?  

### Warehouse Contents (Schema)

![ERD](../1_EDA/Graphics/mermaid-diagram.jpg)


### Relationship Summary

* **COMPANY_DIM → JOB_POSTINGS_FACT**

  * One company can have many job postings
  * `company_id` links both tables

* **JOB_POSTINGS_FACT ↔ SKILLS_DIM** (Many-to-Many via `SKILLS_JOB_DIM`)

  * One job can require many skills
  * One skill can appear in many jobs
  * `SKILLS_JOB_DIM` acts as the bridge table connecting:

    * `job_id` → `JOB_POSTINGS_FACT`
    * `skill_id` → `SKILLS_DIM`

### Schema Type

This is a **Star Schema with a Bridge Table**:

* **Fact Table:** `JOB_POSTINGS_FACT`
* **Dimensions:** `COMPANY_DIM`, `SKILLS_DIM`
* **Bridge Table:** `SKILLS_JOB_DIM` for many-to-many skill relationships.


## Tech Stack

- Query Engine: DuckDB via Motherduck Warehouse
- Langauge(s): SQL ( ANSI-style) with Bash
- Data Model: Star schema with fact, dimension and bridge tables.
- Development: VS Code for SQL editing with  Terminal (Bash) for DuckDB CLI
- Version Control: Git/Github for versioned SQL scripts

## Repository Structure
    1_EDA/
    ├── 01_top_demanded_skills.sql    # Demand analysis query
    ├── 02_top_paying_skills.sql      # Salary analysis query
    ├── 03_optimal_skills.sql         # Combined demand/salary optimization
    └── README.md                     # You are here
## Analysis
The following queries are aggregated, filtered and sorted to determine:

1. [Top_Skills_Demand (Top 10 Skills by Demand)](C:\Users\spino\OneDrive\Desktop\Data\SQL_Data_Engineering\1_Basics\Projects\1_EDA\01_Top_Demanded_Skills.sql)
2. [Top_Skills_Salary (Highest Median Salary by Skill)](C:\Users\spino\OneDrive\Desktop\Data\SQL_Data_Engineering\1_Basics\Projects\1_EDA\02_Top_Paying_skills.sql)
3. [Optimal_Skills_Salary (Top 25 Skills by Demand, Salary)](C:\Users\spino\OneDrive\Desktop\Data\SQL_Data_Engineering\1_Basics\Projects\1_EDA\03_Optimal_Skills.sql)


## Conclusion
### Key Insights
- Core languages: SQL and Python each appear in ~29,000 job postings, making them the most demanded skills
-  Cloud platforms: AWS and Azure are critical for modern data engineering roles-
-  Infra & tooling: Kubernetes, Docker, and Terraform are associated with premium salaries
-  Big data tools: Apache Spark shows strong demand with competitive compensation

### SQL Skills Demonstrated  

**Query Design & Optimization** 

- Complex Joins: Multi-table INNER JOIN operations across job_postings_fact, skills_job_dim, and skills_dim  
- Aggregations: COUNT(), MEDIAN(), ROUND() for statistical analysis  
- Filtering: Boolean logic with WHERE clauses and multiple conditions (job_title_short, job_work_from_home, salary_year_avg IS NOT NULL)  
- Sorting & Limiting: ORDER BY with DESC and LIMIT for top-N analysis  

**Data Analysis Techniques**

- Grouping: GROUP BY for categorical analysis by skill
- Mathematical Functions: LN() for natural logarithm transformation to normalize demand metrics
- Calculated Metrics: Derived optimal score combining log-transformed demand with median salary
- HAVING Clause: Filtering aggregated results (skills with >= 100 postings)
- NULL Handling: Proper filtering of incomplete records (salary_year_avg IS NOT NULL)
[def]: 1_Basics\Projects\1_EDA\Graphics\mermaid-diagram.jpg