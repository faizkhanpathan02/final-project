-- FILE: 02_data.sql
-- Purpose: Populates the tables with sample data

-- Insert Departments
INSERT INTO Departments (DepartmentID, DepartmentName) VALUES 
(1, 'Computer Science'), 
(2, 'Mathematics');

-- Insert Students
INSERT INTO Students (StudentID, FirstName, LastName, Email, BirthDate, EnrollmentDate) VALUES 
(1, 'John', 'Doe', 'john.doe@email.com', '2000-01-15', '2022-08-01'),
(2, 'Jane', 'Smith', 'jane.smith@email.com', '1999-05-25', '2021-08-01'),
(3, 'Mike', 'Brown', 'mike.b@email.com', '2001-03-10', '2023-09-01');

-- Insert Instructors
INSERT INTO Instructors (InstructorID, FirstName, LastName, Email, DepartmentID, Salary) VALUES 
(1, 'Alice', 'Johnson', 'alice.johnson@univ.com', 1, 85000.00),
(2, 'Bob', 'Lee', 'bob.lee@univ.com', 2, 78000.00);

-- Insert Courses
INSERT INTO Courses (CourseID, CourseName, DepartmentID, Credits) VALUES 
(101, 'Introduction to SQL', 1, 3),
(102, 'Data Structures', 1, 4),
(103, 'Calculus I', 2, 4);

-- Insert Enrollments
INSERT INTO Enrollments (EnrollmentID, StudentID, CourseID, EnrollmentDate) VALUES 
(1, 1, 101, '2022-08-01'), -- John taking SQL
(2, 2, 102, '2021-08-01'), -- Jane taking Data Structures
(3, 1, 102, '2022-08-15'); -- John taking Data Structures (Required for Query #5)