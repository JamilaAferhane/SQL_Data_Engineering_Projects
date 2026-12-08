select 33 from hi;
select 'jamila ' ;

SELECT *

FROM information_schema.information_schema_catalog_name;
describe job_postings_fact;

pragma show_tables;

Explain analyze
SELECT 
    jpf.job_id,
    jpf.job_title_short,
    sd.skills
FROM job_postings_fact AS jpf
LEFT JOIN skills_job_dim AS sjd
ON jpf.job_id = sjd.job_id
INNER JOIN skills_dim AS sd
ON sd.skill_id = sjd.skill_id;