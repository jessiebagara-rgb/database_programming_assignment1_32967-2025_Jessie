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

