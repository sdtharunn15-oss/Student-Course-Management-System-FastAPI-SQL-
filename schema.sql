-- Student Course Management System
-- Database Schema Script

-- Create Database
CREATE DATABASE student_db;

USE student_db;


-- Students Table

CREATE TABLE students (
    id INT AUTO_INCREMENT PRIMARY KEY,
    name VARCHAR(100) NOT NULL,
    email VARCHAR(100) UNIQUE NOT NULL,
    age INT NOT NULL
);

-- Courses Table

CREATE TABLE courses (
    id INT AUTO_INCREMENT PRIMARY KEY,
    title VARCHAR(100) NOT NULL,
    description VARCHAR(255)
);

-- Enrollments Table

CREATE TABLE enrollments (
    id INT AUTO_INCREMENT PRIMARY KEY,
    student_id INT NOT NULL,
    course_id INT NOT NULL,

    CONSTRAINT fk_student
        FOREIGN KEY (student_id)
        REFERENCES students(id)
        ON DELETE CASCADE,

    CONSTRAINT fk_course
        FOREIGN KEY (course_id)
        REFERENCES courses(id)
        ON DELETE CASCADE,

    CONSTRAINT unique_enrollment
        UNIQUE(student_id, course_id)
);

-- Sample Student Data

INSERT INTO students (name, email, age)
VALUES
('Tharun', 'tharun@gmail.com', 22),
('Rahul', 'rahul@gmail.com', 21),
('Priya', 'priya@gmail.com', 20),
('Arun', 'arun@gmail.com', 23);

-- Sample Course Data

INSERT INTO courses (title, description)
VALUES
('Python', 'Python Programming Fundamentals'),
('FastAPI', 'Backend Development using FastAPI'),
('SQL', 'Database Management and Queries'),
('Data Structures', 'Core Data Structures Concepts');

-- Sample Enrollment Data

INSERT INTO enrollments (student_id, course_id)
VALUES
(1, 1),
(1, 2),
(2, 1),
(2, 3),
(3, 2),
(4, 4);

-- SQL TASKS

 1. Find students enrolled in multiple courses

SELECT
    s.id,
    s.name,
    COUNT(e.course_id) AS total_courses
FROM students s
JOIN enrollments e
ON s.id = e.student_id
GROUP BY s.id, s.name
HAVING COUNT(e.course_id) > 1;


2. Calculate total students in each course

SELECT
    c.id,
    c.title,
    COUNT(e.student_id) AS total_students
FROM courses c
LEFT JOIN enrollments e
ON c.id = e.course_id
GROUP BY c.id, c.title;

 

3. Find top enrolled course

SELECT
    c.id,
    c.title,
    COUNT(e.student_id) AS total_students
FROM courses c
JOIN enrollments e
ON c.id = e.course_id
GROUP BY c.id, c.title
ORDER BY total_students DESC
LIMIT 1;


4. List students not enrolled in any course

SELECT
    s.id,
    s.name
FROM students s
LEFT JOIN enrollments e
ON s.id = e.student_id
WHERE e.student_id IS NULL;


5. View all students

SELECT * FROM students;

 6. View all courses

SELECT * FROM courses;


 7. View all enrollments

SELECT * FROM enrollments;


-- End of Script