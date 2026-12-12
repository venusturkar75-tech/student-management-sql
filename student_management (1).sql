-- Student Management System (MySQL 8)

DROP TABLE IF EXISTS enrolments;
DROP TABLE IF EXISTS students;
DROP TABLE IF EXISTS courses;

-- 1. Tables
CREATE TABLE students (
    student_id INT PRIMARY KEY,
    name       VARCHAR(100) NOT NULL,
    email      VARCHAR(100) NOT NULL UNIQUE,
    city       VARCHAR(50)
);

CREATE TABLE courses (
    course_id   INT PRIMARY KEY,
    course_name VARCHAR(100) NOT NULL UNIQUE,
    credits     INT NOT NULL CHECK (credits > 0)
);

CREATE TABLE enrolments (
    student_id INT NOT NULL,
    course_id  INT NOT NULL,
    marks      INT CHECK (marks BETWEEN 0 AND 100),
    PRIMARY KEY (student_id, course_id),
    FOREIGN KEY (student_id) REFERENCES students(student_id),
    FOREIGN KEY (course_id)  REFERENCES courses(course_id)
);

-- 2. Sample data (fictional)
INSERT INTO students VALUES
(1, 'Aarav Sharma', 'aarav@example.com', 'Nagpur'),
(2, 'Diya Patel',   'diya@example.com',  'Pune'),
(3, 'Rohan Verma',  'rohan@example.com', 'Nagpur'),
(4, 'Sneha Iyer',   'sneha@example.com', 'Mumbai'),
(5, 'Kabir Khan',   'kabir@example.com', 'Pune');

INSERT INTO courses VALUES
(101, 'Database Systems', 4),
(102, 'Java Programming', 4),
(103, 'Data Structures', 3);

INSERT INTO enrolments VALUES
(1, 101, 85), (1, 102, 78),
(2, 101, 92), (2, 103, 88),
(3, 102, 65), (3, 103, 55),
(4, 101, 74), (4, 102, 90),
(5, 103, 40);

-- 3. Update and delete
UPDATE enrolments SET marks = 60 WHERE student_id = 3 AND course_id = 103;
DELETE FROM enrolments WHERE student_id = 5 AND course_id = 103;

-- 4. Students from Nagpur, sorted by name
SELECT name, email FROM students WHERE city = 'Nagpur' ORDER BY name;

-- 5. Each student's courses and marks
SELECT s.name, c.course_name, e.marks
FROM enrolments e
JOIN students s ON s.student_id = e.student_id
JOIN courses c ON c.course_id = e.course_id
ORDER BY s.name, c.course_name;

-- 6. Course-wise summary
SELECT c.course_name,
       COUNT(*) AS total_students,
       ROUND(AVG(e.marks), 2) AS average_marks,
       MAX(e.marks) AS highest_marks
FROM courses c
JOIN enrolments e ON e.course_id = c.course_id
GROUP BY c.course_id, c.course_name;

-- 7. Courses with an average above 75
SELECT c.course_name, ROUND(AVG(e.marks), 2) AS average_marks
FROM courses c
JOIN enrolments e ON e.course_id = c.course_id
GROUP BY c.course_id, c.course_name
HAVING AVG(e.marks) > 75;

-- 8. Students not enrolled in any course
SELECT s.name
FROM students s
LEFT JOIN enrolments e ON e.student_id = s.student_id
WHERE e.student_id IS NULL;

-- 9. Topper(s) in each course
SELECT c.course_name, s.name, e.marks
FROM enrolments e
JOIN students s ON s.student_id = e.student_id
JOIN courses c ON c.course_id = e.course_id
WHERE e.marks = (SELECT MAX(marks) FROM enrolments WHERE course_id = e.course_id)
ORDER BY c.course_name;
