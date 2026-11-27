# Hospital Management: SQL Project

A beginner-friendly SQL project on a hospital database, using simple SQL only.

## Database
7 tables: `patients`, `doctors`, `departments`, `visits`, `billing`, `medicines`, `prescriptions`.
The data is sample (made-up) data, stored as CSV files in the `data/` folder.

## SQL concepts covered
SELECT, WHERE, ORDER BY, LIMIT, DISTINCT, LIKE, IN / NOT IN, BETWEEN,
aggregate functions (COUNT, SUM, AVG, MIN, MAX), GROUP BY, HAVING,
JOINs (up to 4 tables), subqueries, MONTH().

## Files
- `hospital_project_sql_questions.pdf`: 45 practice questions
- `hospital_project.sql`: my solutions (MySQL)
- `data/`: CSV files for all tables

## How to run
1. Create the database: `create database if not exists hospital_project;`
2. Import each CSV from `data/` as a table (table name = file name).
3. Run `hospital_project.sql`.
