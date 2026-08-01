SELECT 'job_posting_fact' as table_name, COUNT(*) as record_count FROM job_posting_fact
UNION ALL
SELECT 'company_dim', COUNT(*) FROM company_dim
UNION ALL
SELECT 'skill_dim', COUNT(*) FROM skills_dim
UNION ALL
SELECT 'skills_job_dict', COUNT(*) FROM skills_job_dict;


SELECT 
    jpf.job_title,
    cd.company_name,
    sd.skill
FROM job_postings_fact jpf
JOIN company_dim cd ON jpf.company_id = cd.company_id
JOIN skills_job_dim sjd ON jpf.job_id = sjd.job_id
JOIN skills_dim sd ON sjd.skill_id = sd.skill_id
LIMIT 5;
