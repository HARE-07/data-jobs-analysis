drop TABLE if EXISTS data_analytics.job;
create table data_analytics.job(
    job_title_short VARCHAR(80),
    job_title VARCHAR(80),
    job_location VARCHAR(50),
    job_via VARCHAR(50),
    job_schedule_types VARCHAR(50),
    job_work_home VARCHAR(50),
    search_location varchar(50),
    job_posted_date DATETIME,
    job_degree_mention VARCHAR(10),
    job_heal_insurance VARCHAR(20),
    job_country varchar(50),
    salary_rate VARCHAR(100),
    salary_year_avg VARCHAR(100),
    salary_hours_avg varchar(100),
    company_name VARCHAR(80),
    job_skill TEXT,
    job_types_skill TEXT

);

TRUNCATE TABLE data_analytics.job;

SET GLOBAL local_infile = 1 -- 

LOAD DATA LOCAL INFILE 'C:/Users/hare2/OneDrive/Desktop/data analysis/data_jobs.csv'
INTO TABLE data_analytics.job
FIELDS TERMINATED BY ','
OPTIONALLY ENCLOSED BY '"'
LINES TERMINATED BY '\n'
IGNORE 1 LINES;
