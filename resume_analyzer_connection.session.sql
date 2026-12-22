CREATE DATABASE IF NOT EXISTS Resume_analyzer;
USE Resume_analyzer;

CREATE TABLE IF NOT EXISTS analysis_results (
    id INT AUTO_INCREMENT PRIMARY KEY,
    resume_name VARCHAR(255),
    match_score DECIMAL(5,2),
    job_description TEXT,
    analysis_date TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    processed_resume TEXT
);
select * from analysis_results;
use resume_analyzer;
select * from resume_analysis;

DELETE FROM analysis_results
ORDER BY id
LIMIT 4;