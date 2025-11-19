-- To Create Database University
CREATE DATABASE University;
-- To Create Student Table
USE University;
CREATE TABLE Students(
Student_ID INT AUTO_INCREMENT PRIMARY KEY,
Student_Name VARCHAR(100) NOT NULL,
Age INT,
Department VARCHAR(100),
Course VARCHAR(100),
Phone_No VARCHAR(15),
Email_ID VARCHAR(100),
GPA DECIMAL(3,2)
);
-- To Insert values
INSERT INTO Students (Student_ID,Student_Name, Age, Department, Course, Phone_No, Email_ID, GPA)
VALUES
(1,'Aarav Sharma', 20, 'Computer Science', 'B.Tech', '9876543210', 'aarav@example.com', 9.1),
(2,'Riya Verma', 19, 'Mathematics', 'B.Sc', '9988776655', NULL, 7.5),
(3,'John Paul', 21, 'Computer Science', 'BCA', '9876501234', 'john@example.com', 8.0),
(4,'Meera Nair', 22, 'Business', 'BBA', '9123456701', NULL, 6.9),
(5,'Harish Kumar', 20, 'Physics', 'B.Sc', '9998887776', 'harish@example.com', 5.8),
(6,'Priya Singh', 18, 'Psychology', 'BA Psychology', '9812345670', 'priya@example.com', 8.8);
-- To return distinct department names:
SELECT DISTINCT Department FROM Students;
-- To find students with NULL and NOT NULL emails:
SELECT * FROM Students WHERE Email_ID IS NULL;
SELECT * FROM Students WHERE Email_ID IS NOT NULL;
-- Using IN, BETWEEN, and NOT BETWEEN operators: 
SELECT * FROM Students
WHERE Course IN ('B.Tech', 'B.Sc', 'BCA');
SELECT * FROM Students
WHERE GPA BETWEEN 7.0 AND 9.0;
SELECT * FROM Students
WHERE GPA NOT BETWEEN 7.0 AND 9.0;


