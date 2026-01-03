-- FILE: 03_queries.sql
-- Purpose: Solutions to the 16 Project Tasks

-- 1. Perform CRUD Operations
-- Create:
INSERT INTO Students VALUES (4, 'Test', 'Student', 'test@email.com', '2000-01-01', '2024-01-01');
-- Read:
SELECT * FROM Students WHERE StudentID = 4;
-- Update:
UPDATE Students SET Email = 'updated@email.com' WHERE StudentID = 4;
-- Delete:
DELETE FROM Students WHERE StudentID = 4;


-- 2. Retrieve students who enrolled after 2022
SELECT * FROM Students 
WHERE EnrollmentDate > '2022-12-31';


-- 3. Retrieve courses offered by the Mathematics department (limit 5)
SELECT c.CourseName 
FROM Courses c
JOIN Departments d ON c.DepartmentID = d.DepartmentID
WHERE d.DepartmentName = 'Mathematics'
LIMIT 5;


-- 4. Get number of students enrolled in each course (> 5 students)
-- Note: With current sample data, this will return 0 rows, but the logic is correct.
SELECT CourseID, COUNT(StudentID) as StudentCount
FROM Enrollments
GROUP BY CourseID
HAVING COUNT(StudentID) > 5;


-- 5. Find students enrolled in BOTH 'Introduction to SQL' and 'Data Structures'
SELECT s.FirstName, s.LastName
FROM Students s
JOIN Enrollments e ON s.StudentID = e.StudentID
JOIN Courses c ON e.CourseID = c.CourseID
WHERE c.CourseName IN ('Introduction to SQL', 'Data Structures')
GROUP BY s.StudentID
HAVING COUNT(DISTINCT c.CourseName) = 2;


-- 6. Find students enrolled in EITHER 'Introduction to SQL' or 'Data Structures'
SELECT DISTINCT s.FirstName, s.LastName
FROM Students s
JOIN Enrollments e ON s.StudentID = e.StudentID
JOIN Courses c ON e.CourseID = c.CourseID
WHERE c.CourseName IN ('Introduction to SQL', 'Data Structures');


-- 7. Calculate the average number of credits for all courses
SELECT AVG(Credits) as AverageCredits FROM Courses;


-- 8. Find the maximum salary of instructors in the Computer Science department
SELECT MAX(i.Salary) as MaxCS_Salary
FROM Instructors i
JOIN Departments d ON i.DepartmentID = d.DepartmentID
WHERE d.DepartmentName = 'Computer Science';


-- 9. Count the number of students enrolled in each department
SELECT d.DepartmentName, COUNT(DISTINCT e.StudentID) as StudentCount
FROM Departments d
JOIN Courses c ON d.DepartmentID = c.DepartmentID
JOIN Enrollments e ON c.CourseID = e.CourseID
GROUP BY d.DepartmentName;


-- 10. INNER JOIN: Retrieve students and their corresponding courses
SELECT s.FirstName, s.LastName, c.CourseName
FROM Students s
INNER JOIN Enrollments e ON s.StudentID = e.StudentID
INNER JOIN Courses c ON e.CourseID = c.CourseID;


-- 11. LEFT JOIN: Retrieve all students and their corresponding courses
SELECT s.FirstName, s.LastName, c.CourseName
FROM Students s
LEFT JOIN Enrollments e ON s.StudentID = e.StudentID
LEFT JOIN Courses c ON e.CourseID = c.CourseID;


-- 12. Subquery: Find students enrolled in courses that have more than 10 students
SELECT DISTINCT s.FirstName, s.LastName
FROM Students s
JOIN Enrollments e ON s.StudentID = e.StudentID
WHERE e.CourseID IN (
    SELECT CourseID
    FROM Enrollments
    GROUP BY CourseID
    HAVING COUNT(StudentID) > 10
);


-- 13. Extract the year from the EnrollmentDate
SELECT FirstName, LastName, YEAR(EnrollmentDate) as EnrollmentYear 
FROM Students;


-- 14. Concatenate the instructor's first and last name
SELECT CONCAT(FirstName, ' ', LastName) as InstructorFullName 
FROM Instructors;


-- 15. Calculate the running total of students enrolled in courses
SELECT 
    EnrollmentDate,
    COUNT(StudentID) as DailyEnrollments,
    SUM(COUNT(StudentID)) OVER (ORDER BY EnrollmentDate) as RunningTotal
FROM Enrollments
GROUP BY EnrollmentDate;


-- 16. Label students as 'Senior' or 'Junior'
-- Logic: If enrolled more than 4 years ago = Senior
SELECT 
    FirstName, 
    EnrollmentDate,
    CASE 
        WHEN DATEDIFF(CURRENT_DATE, EnrollmentDate) > (365 * 4) THEN 'Senior'
        ELSE 'Junior'
    END as StudentStatus
FROM Students;