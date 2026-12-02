/*
--------------------------------------------------

Purpose:
Creates a Course table to maintain
college course information.

Constraints used:
1. PRIMARY KEY
2. AUTO_INCREMENT
3. NOT NULL
4. UNIQUE
5. CHECK
6. DEFAULT
--------------------------------------------------
*/

USE college_db;

CREATE TABLE course
(
    course_id INT PRIMARY KEY AUTO_INCREMENT,
    course_name VARCHAR(100) NOT NULL,
    course_code VARCHAR(20) UNIQUE NOT NULL,
    duration INT CHECK (duration > 0),
    fee DECIMAL(10,2) CHECK (fee >= 0),
    status VARCHAR(20) DEFAULT 'Active'
);

-- Display table structure
DESCRIBE course;