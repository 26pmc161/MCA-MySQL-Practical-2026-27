-- Select the College database
USE college_db;


-- 1. INDEXING

-- Create an index on student email
CREATE INDEX idx_student_email
ON student(email);

-- Display the index
SHOW INDEX FROM student;


-- 2. DROP INDEX

-- Remove the created index
DROP INDEX idx_student_email
ON student;

-- Verify that the index is removed
SHOW INDEX FROM student;


-- 3. TRUNCATE

-- View student records before truncating
SELECT * FROM student;

-- Count records before truncating
SELECT COUNT(*) FROM student;

-- Remove all records from the student table
TRUNCATE TABLE student;

-- View records after truncating
SELECT * FROM student;

-- Verify that the table structure still exists
DESCRIBE student;

-- Count records after truncating
SELECT COUNT(*) FROM student;