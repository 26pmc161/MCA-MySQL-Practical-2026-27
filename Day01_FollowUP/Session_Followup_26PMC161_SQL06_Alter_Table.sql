

-- Database: college_db

USE college_db;

-- 1. Check existing table structures
DESCRIBE student;
DESCRIBE department;

-- 2. Add phone_number column to student table
ALTER TABLE student
ADD COLUMN phone_number VARCHAR(15);

-- 3. Modify student_name column size
ALTER TABLE student
MODIFY COLUMN student_name VARCHAR(100);

-- 4. Drop building column from department table
ALTER TABLE department
DROP COLUMN building;

-- 5. Verify the changes
DESCRIBE student;
DESCRIBE department;
