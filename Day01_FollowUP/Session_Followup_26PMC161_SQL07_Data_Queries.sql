
-- STEP 7: DATA RETRIEVAL AND SQL QUERIES
-- Database: college_db

USE college_db;

-- 1. Display students whose age is greater than 20
--    and department_id is 1
SELECT *
FROM student
WHERE age > 20 AND department_id = 1;


-- 2. Display students whose email ends with @gmail.com
SELECT *
FROM student
WHERE email LIKE '%@gmail.com';


-- 3. Display students ordered by admission date (newest first)
SELECT *
FROM student
ORDER BY admission_date DESC;


-- 4. Count the total number of students
SELECT COUNT(*) AS total_students
FROM student;


-- 5. Calculate the average age of students
SELECT AVG(age) AS average_age
FROM student;


-- 6. Count students in each department
SELECT department_id, COUNT(*) AS total_students
FROM student
GROUP BY department_id;


-- 7. Display student details along with department names
SELECT
    student.student_name,
    student.email,
    department.department_name
FROM student
INNER JOIN department
ON student.department_id = department.department_id;
