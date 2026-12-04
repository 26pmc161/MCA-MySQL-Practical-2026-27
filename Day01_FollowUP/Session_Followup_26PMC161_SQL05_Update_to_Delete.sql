
USE college_db;

-- Exercise 1: Update Arun Kumar's department

UPDATE student
SET department_id = 2
WHERE  student_id = 1;


-- Check updated student record

SELECT * FROM student
WHERE student_name = 'Albin Reji';


-- Exercise 2: Increase all course fees by 10%

UPDATE course
SET fee = fee * 1.10;


-- Display updated course fees

SELECT course_name, fee
FROM course;


-- Exercise 3: Delete Amit Singh's record

DELETE FROM student
WHERE student_name = 'Amit Singh';


-- Check student records

SELECT * FROM student;


-- Exercise 4: Try deleting Science department

DELETE FROM department
WHERE department_id = 11;

