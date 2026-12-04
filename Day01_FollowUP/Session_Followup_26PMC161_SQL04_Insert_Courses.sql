
USE college_db;

-- Create the course table

CREATE TABLE IF NOT EXISTS course
(
    course_id INT PRIMARY KEY AUTO_INCREMENT,
    course_name VARCHAR(100) NOT NULL,
    course_code VARCHAR(20) UNIQUE NOT NULL,
    duration INT,
    fee DECIMAL(10,2),
    status VARCHAR(20)
);

-- Check course table structure

DESCRIBE course;

-- Insert three courses

INSERT INTO course
(course_name, course_code, duration, fee, status)
VALUES
('BSc Computer Science', 'CS101', 3, 45000.00, 'Active'),
('BCom', 'CM101', 3, 30000.00, 'Active'),
('BA English', 'EN101', 3, 25000.00, 'Inactive');

-- Display all courses

SELECT * FROM course;
