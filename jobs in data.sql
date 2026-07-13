-- CREATE DATABASE IF NOT EXISTS JobsInData;

USE JobsInData;

-- Show first five rows of jobs table
SELECT * 
FROM jobs
LIMIT 5;

-- Number of rows in table jobs
SELECT COUNT(*) As Number_of_rows
FROM jobs;

-- Missing values in the column salary in usd
SELECT COUNT(*)
FROM jobs
WHERE salary_in_usd IS NULL;

-- retun number of jobs in each job category. Ordered from lowest
SELECT job_category, COUNT(job_title) AS number_of_jobs
FROM jobs
GROUP BY job_category
ORDER BY COUNT(job_title);

-- maximum salary in every job category from lowest
SELECT job_category, MAX(salary_in_usd) AS highest_salary
FROM jobs
GROUP BY job_category
ORDER BY MAX(salary_in_usd);