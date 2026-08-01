-- company table 
create table company_dim (
    company_id int AUTO_INCREMENT PRIMARY KEY,
    company_name VARCHAR(500)
)

CREATE TABLE skills_dim (
    skill_id   INT AUTO_INCREMENT PRIMARY KEY,
    skill_name VARCHAR(100) UNIQUE
);


create table job_posting_fact(
      job_id                            int AUTO_INCREMENT PRIMARY key,
      staging_id                        int,
      company_id                        int,
      job_title_short                   VARCHAR(150),
      job_title                         varchar(150),
      job_location                      varchar(250),
       job_via                           VARCHAR(150),
      job_schedule_types                  VARCHAR(50),
      job_work_home                        BOOLEAN,
      search_location                      VARCHAR(50),
      job_posted_date                       DATETIME,
      job_degree_mention                     BOOLEAN,
      job_heal_insurance                     BOOLEAN,
      job_country                            VARCHAR(50),
      salary_rate                               VARCHAR(10),
      salary_year_avg                           DECIMAL(10,2),
      salary_hours_avg                           DECIMAL(10,2),
      FOREIGN KEY (company_id) REFERENCES company_dim(company_id)
  );


CREATE TABLE skills_job_dict (
    job_id   INT,
    skill_id INT,
    PRIMARY KEY (job_id, skill_id),
    FOREIGN KEY (job_id) REFERENCES job_posting_fact(job_id),
    FOREIGN KEY (skill_id) REFERENCES skills_dim(skill_id)
);
