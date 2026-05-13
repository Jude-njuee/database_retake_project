-- University Management System Database
-- B103 Databases & Big Data Project

CREATE DATABASE UniversityManagementSystem;
USE UniversityManagementSystem;

CREATE TABLE STUDENT (
    student_id INT PRIMARY KEY,
    first_name VARCHAR(50) NOT NULL,
    last_name VARCHAR(50) NOT NULL,
    email VARCHAR(100) NOT NULL,
    phone VARCHAR(20),
    enrol_date DATE NOT NULL
);

CREATE TABLE INSTRUCTOR (
    instructor_id INT PRIMARY KEY,
    first_name VARCHAR(50) NOT NULL,
    last_name VARCHAR(50) NOT NULL,
    department VARCHAR(100) NOT NULL,
    hire_date DATE NOT NULL
);

CREATE TABLE COURSE (
    course_id INT PRIMARY KEY,
    course_name VARCHAR(100) NOT NULL,
    course_no VARCHAR(20) NOT NULL,
    instructor_id INT
);

CREATE TABLE ENROLLMENT (
    enrollment_id INT PRIMARY KEY,
    enrollment_date DATE NOT NULL,
    student_id INT NOT NULL,
    course_id INT NOT NULL
);

ALTER TABLE COURSE ADD FOREIGN KEY (instructor_id) REFERENCES INSTRUCTOR(instructor_id);
ALTER TABLE ENROLLMENT ADD FOREIGN KEY (student_id) REFERENCES STUDENT(student_id);
ALTER TABLE ENROLLMENT ADD FOREIGN KEY (course_id) REFERENCES COURSE(course_id);

INSERT INTO INSTRUCTOR VALUES
(101, 'Robert', 'Anderson', 'Computer Science', '2015-08-15'),
(102, 'Susan', 'Clark', 'Business Administration', '2018-01-10'),
(103, 'Michael', 'Lee', 'Engineering', '2012-09-01'),
(104, 'Linda', 'White', 'Mathematics', '2020-08-20'),
(105, 'James', 'Taylor', 'Computer Science', '2016-03-15');

INSERT INTO STUDENT VALUES
(1, 'Alice', 'Johnson', 'alice@university.edu', '555-0101', '2024-09-01'),
(2, 'Brian', 'Smith', 'brian@university.edu', '555-0102', '2024-09-01'),
(3, 'Carla', 'Williams', 'carla@university.edu', '555-0103', '2024-09-01'),
(4, 'David', 'Brown', 'david@university.edu', '555-0104', '2024-01-15'),
(5, 'Emma', 'Jones', 'emma@university.edu', '555-0105', '2023-09-01'),
(6, 'Frank', 'Garcia', 'frank@university.edu', '555-0106', '2024-09-01'),
(7, 'Grace', 'Miller', 'grace@university.edu', '555-0107', '2023-09-01'),
(8, 'Henry', 'Davis', 'henry@university.edu', '555-0108', '2024-01-15'),
(9, 'Ivy', 'Martinez', 'ivy@university.edu', '555-0109', '2024-09-01'),
(10, 'Jack', 'Wilson', 'jack@university.edu', '555-0110', '2023-09-01');

INSERT INTO COURSE VALUES
(201, 'Introduction to Programming', 'CS101', 101),
(202, 'Data Structures', 'CS201', 101),
(203, 'Database Systems', 'CS301', 105),
(204, 'Principles of Management', 'BUS101', 102),
(205, 'Marketing Fundamentals', 'BUS201', 102),
(206, 'Statics', 'ENG101', 103),
(207, 'Calculus I', 'MATH101', 104),
(208, 'Linear Algebra', 'MATH201', 104);

INSERT INTO ENROLLMENT VALUES
(1, '2024-09-05', 1, 201),
(2, '2024-09-05', 1, 202),
(3, '2024-09-05', 1, 203),
(4, '2024-09-05', 2, 204),
(5, '2024-09-05', 2, 205),
(6, '2024-09-05', 3, 201),
(7, '2024-09-05', 3, 203),
(8, '2024-09-05', 4, 206),
(9, '2024-09-05', 5, 207),
(10, '2024-09-05', 5, 208),
(11, '2024-09-05', 6, 201),
(12, '2024-09-05', 6, 202),
(13, '2024-09-05', 7, 204),
(14, '2024-09-05', 8, 206),
(15, '2024-09-05', 9, 207),
(16, '2024-09-05', 9, 208),
(17, '2024-09-05', 10, 201),
(18, '2024-09-05', 10, 202),
(19, '2024-09-05', 10, 203),
(20, '2024-09-05', 3, 202);

SELECT * FROM STUDENT;
SELECT * FROM INSTRUCTOR;
SELECT * FROM COURSE;
SELECT * FROM ENROLLMENT;