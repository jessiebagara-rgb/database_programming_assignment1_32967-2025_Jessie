# database_programming_assignment1_32967-2025_Jessie
# CTEs &amp; SQL Window Functions Project 
Business Scenario - Student Information System

--Descriptive Analysis 

The Student Information System database was analyzed using Common Table Expressions (CTEs) and SQL Window Functions to evaluate student academic performance. The Simple CTE identified students who scored above 80, indicating high-performing students. The Multiple CTE calculated each student's average grade and filtered those whose average exceeded 80. The Recursive CTE demonstrated how recursive queries can generate sequential values, which can be applied to academic calendars or semester schedules.

The CTE with Aggregation calculated the average grade for each department, allowing comparison of departmental academic performance. The CTE combined with JOIN operations generated a comprehensive academic report by linking students, courses, and enrollment records.

Window Functions provided additional insights into student performance. Ranking functions (`ROW_NUMBER()`, `RANK()`, `DENSE_RANK()`, and `PERCENT_RANK()`) ranked students according to their grades. Aggregate window functions (`SUM() OVER()`, `AVG() OVER()`, `MIN() OVER()`, and `MAX() OVER()`) displayed overall academic statistics without grouping the records. The `LAG()` function compared each student's grade with the previous grade in ascending order, while `NTILE(4)` divided students into four performance categories based on their grades.

Overall, the analysis showed that several students consistently achieved grades above 80, while the department averages indicated differences in academic performance across departments.



-- Diagnostic Analysis 

The results indicate that students with consistently high grades performed well across multiple courses, resulting in higher average scores and better rankings. Departmental averages differed because each department contained students with varying academic performance levels and different course enrollments.

The use of Common Table Expressions simplified complex SQL queries by dividing them into logical sections, making the code easier to understand and maintain. Window Functions enabled detailed analytical reporting without losing individual student records, allowing comparisons between students while still displaying overall statistics.

These techniques demonstrated how relational databases can efficiently analyze academic performance, identify high-achieving students, and evaluate departmental results.



-- Prescriptive Analysis 

Based on the analysis, the institution should recognize and reward high-performing students through scholarships, academic awards, or mentoring opportunities. Students whose grades fall below the departmental average should receive additional academic support such as tutoring, counseling, or remedial classes.

Department administrators should regularly monitor average grades to identify departments or courses that require curriculum improvements or additional instructional resources. The university should continue using SQL analytical features such as CTEs and Window Functions to automate academic reporting, monitor student performance throughout each semester, and support evidence-based decision-making.

By implementing these recommendations, the institution can improve student success, enhance academic quality, and make better use of its student information system for ongoing performance evaluation.



