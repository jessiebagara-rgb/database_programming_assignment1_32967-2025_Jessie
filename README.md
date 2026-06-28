# database_programming_assignment1_32967-2025_Jessie
# CTEs &amp; SQL Window Functions Project 
-- This code is to use the database created
use school;

drop table Students;

 -- The creation of the table Students and its colomns
Create table Students(
	Student_ID INT primary key,
    First_name VARCHAR(20) NOT NULL,
    Last_name VARCHAR(20) NOT NULL,
    Department VARCHAR(20) NOT NULL,
    Level_year VARCHAR(20) NOT NULL);

-- Inserting values into the table
INSERT INTO Students VALUES (1,'John','Smith','Computer Science',1);
INSERT INTO Students VALUES (2,'Mary','Jones','Computer Science',2);
INSERT INTO Students VALUES (3,'David','Brown','Business',1);
INSERT INTO Students VALUES (4,'Sarah','Wilson','Business',3);
INSERT INTO Students VALUES (5,'James','Taylor','Engineering',2);

-- The creation of the table Course and its colomns
Create table Courses(
	Course_ID INT primary key,
    Course_name VARCHAR(20) NOT NULL,
    Credit_number VARCHAR(20) NOT NULL);
  
-- Inserting values into the table
INSERT INTO Courses VALUES (101,'Database Systems',3);
INSERT INTO Courses VALUES (102,'Programming',4);
INSERT INTO Courses VALUES (103,'Accounting',3);
INSERT INTO Courses VALUES (104,'Networks',3);
    
-- The creation of the table Enrollment and its colomns
Create table Enrollments(
	Enrollment_ID INT primary key,
    Student_ID INT ,
    Course_ID INT,
    Semester VARCHAR(20) NOT NULL,
    Grade VARCHAR(20) NOT NULL);
    
-- Inserting values into the table
INSERT INTO Enrollments VALUES (1,1,101,'2026A',78);
INSERT INTO Enrollments VALUES (2,1,102,'2026A',85);
INSERT INTO Enrollments VALUES (3,2,101,'2026A',92);
INSERT INTO Enrollments VALUES (4,2,104,'2026A',88);
INSERT INTO Enrollments VALUES (5,3,103,'2026A',70);
INSERT INTO Enrollments VALUES (6,4,103,'2026A',95);
INSERT INTO Enrollments VALUES (7,5,102,'2026A',81);
INSERT INTO Enrollments VALUES (8,5,104,'2026A',76);




-- Simple CTE
-- This is allows for sutudents with grades above 80 to be displayed
WITH HighScores AS (
    SELECT student_id, grade
    FROM Enrollments
    WHERE grade > 80)
SELECT * FROM HighScores;

-- Multiple CTE
WITH StudentGrades AS (
SELECT student_id,
AVG(grade) AvgGrade
FROM Enrollments
GROUP BY student_id),

TopStudents AS (
SELECT * FROM StudentGrades
WHERE AvgGrade > 80)

SELECT * FROM TopStudents;

-- Recursive CTE
-- Demonstrates recursive processing useful for generating academic weeks or semester schedules.
WITH Numbers (num) AS (
SELECT 1 FROM dual
UNION ALL

SELECT num+1
FROM Numbers
WHERE num < 5)

SELECT * FROM Numbers;

-- CTE with Aggregation
WITH DepartmentAverage AS (
SELECT s.department,
AVG(e.grade) AverageGrade

FROM Students s
JOIN Enrollments e
ON s.student_id=e.student_id
GROUP BY s.department)

SELECT * FROM DepartmentAverage;


-- CTE with JOIN
-- Produces a complete academic report for every student.
WITH StudentCourses AS (
SELECT
s.first_name,
c.course_name,
e.grade

FROM Students s

JOIN Enrollments e
ON s.student_id=e.student_id

JOIN Courses c
ON e.course_id=c.course_id)

SELECT * FROM StudentCourses;


