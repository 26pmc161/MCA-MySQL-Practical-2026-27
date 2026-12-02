/*

Purpose:
Inserts department details into the
Department table and student details
into the Student table.

Displays the inserted records using
SELECT statements.

Concepts used:
1. USE
2. INSERT INTO
3. VALUES
4. SELECT
5. Foreign Key Relationship
--------------------------------------------------
*/
USE college_db;

INSERT INTO department
(department_name, building)
VALUES
('Computer Applications', 'Block A'),
('Commerce', 'Block B');
SELECT * FROM department;
INSERT INTO student
(student_name, email, age, admission_date, department_id)
VALUES
('Albin Reji', 'albin@gmail.com', 21, '2026-06-01', 1);
SELECT * FROM student;