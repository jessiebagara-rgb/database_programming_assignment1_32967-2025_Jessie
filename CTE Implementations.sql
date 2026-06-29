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