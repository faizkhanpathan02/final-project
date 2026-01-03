# University Course Management System

## Project Overview
This represents the Final Project for the SQL Database course. The objective was to design a relational database for a university system and perform complex SQL operations including CRUD, Joins, Aggregations, and Window Functions.

## Files in this Repository
* **01_schema.sql**: Contains the DDL commands to create the tables (Students, Courses, Instructors, Enrollments).
* **02_data.sql**: Contains the DML commands to insert sample data for testing.
* **03_queries.sql**: Contains the solutions to the 16 specific project tasks/queries.

## Assumptions Made
1.  **Missing Field:** The original prompt for the `Instructors` table did not include a Salary column, but Query #8 required calculating a maximum salary. I added a `Salary` (DECIMAL) column to the Instructors table definition.
2.  **Platform:** The SQL syntax used is compatible with MySQL.
3.  **Department Mapping:** Assumed Computer Science = ID 1 and Mathematics = ID 2.

## How to Run
1.  Open your SQL tool (MySQL Workbench, DBeaver, etc.).
2.  Run the script `01_schema.sql` to build the database.
3.  Run the script `02_data.sql` to populate the data.
4.  Execute individual queries from `03_queries.sql` to view the results.

## Author
[FAIZ KHAN]