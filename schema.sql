-- University Database Schema
-- Relational Databases Homework

CREATE TABLE departments (
    dept_id   INT          PRIMARY KEY AUTO_INCREMENT,
    dept_name VARCHAR(100) NOT NULL,
    building  VARCHAR(50)
);

CREATE TABLE students (
    student_id      INT          PRIMARY KEY AUTO_INCREMENT,
    first_name      VARCHAR(50)  NOT NULL,
    last_name       VARCHAR(50)  NOT NULL,
    email           VARCHAR(100) UNIQUE NOT NULL,
    enrollment_date DATE         NOT NULL,
    dept_id         INT,
    FOREIGN KEY (dept_id) REFERENCES departments(dept_id)
);

CREATE TABLE professors (
    prof_id    INT          PRIMARY KEY AUTO_INCREMENT,
    first_name VARCHAR(50)  NOT NULL,
    last_name  VARCHAR(50)  NOT NULL,
    email      VARCHAR(100) UNIQUE NOT NULL,
    dept_id    INT,
    FOREIGN KEY (dept_id) REFERENCES departments(dept_id)
);

-- TODO: Add courses table (course_id, course_name, credits, dept_id, prof_id)

-- TODO: Add enrollments table linking students and courses (enrollment_id, student_id, course_id, grade, semester)
