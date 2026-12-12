# Student Management System (SQL)

A small relational database that stores students, courses, enrolments and marks. The sample data is fictional.

## Tables

| Table | Purpose | Keys |
|---|---|---|
| students | Student details | Primary key: student_id |
| courses | Course details | Primary key: course_id |
| enrolments | Which student takes which course, with marks | Primary key: (student_id, course_id), with foreign keys to both tables |

`enrolments` resolves the many-to-many relationship between students and courses.

## Concepts used

Constraints, INSERT, UPDATE, DELETE, WHERE, ORDER BY, INNER JOIN, LEFT JOIN, COUNT, AVG, MAX, GROUP BY, HAVING and subqueries.

## How to run (MySQL 8)

```sql
CREATE DATABASE student_db;
USE student_db;
SOURCE student_management.sql;
```

The script drops and recreates its three tables, so run it in a separate database.
