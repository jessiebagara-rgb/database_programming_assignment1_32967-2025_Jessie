-- Ranks every grade uniquely.
SELECT
student_id,
grade,
ROW_NUMBER() OVER(ORDER BY grade DESC) RowNum
FROM Enrollments;

-- Students with equal grades receive the same rank.
SELECT
student_id,
grade,
RANK() OVER(ORDER BY grade DESC) Ranking
FROM Enrollments;

-- Ranks without gaps
SELECT
student_id,
grade,
DENSE_RANK() OVER(ORDER BY grade DESC) Ranking
FROM Enrollments;

-- Shows each student's relative standing
SELECT
student_id,
grade,
PERCENT_RANK() OVER(ORDER BY grade) PercentRank
FROM Enrollments;

-- Displays the total of all grades
SELECT
student_id,
grade,
SUM(grade) OVER() TotalGrades
FROM Enrollments;

SELECT
student_id,
grade,
AVG(grade) OVER() AverageGrade
FROM Enrollments;

SELECT
student_id,
grade,
MIN(grade) OVER() LowestGrade
FROM Enrollments;

SELECT
student_id,
grade,
MAX(grade) OVER() HighestGrade
FROM Enrollments;

-- Compares each student's grade with the previous grade.
SELECT
student_id,
grade,
LAG(grade) OVER(ORDER BY grade) PreviousGrade
FROM Enrollments;

-- Divides students into four performance groups
SELECT
student_id,
grade,
NTILE(4) OVER(ORDER BY grade DESC) Quartile
FROM Enrollments;