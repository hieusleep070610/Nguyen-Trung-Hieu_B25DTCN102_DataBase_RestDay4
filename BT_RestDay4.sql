
CREATE DATABASE edu_pro;
USE edu_pro;

CREATE TABLE teachers (
    teacher_id INT PRIMARY KEY AUTO_INCREMENT,
    full_name VARCHAR(100) NOT NULL,
    salary DECIMAL(10,2) CHECK (salary > 0)
);

CREATE TABLE courses (
    course_id INT PRIMARY KEY AUTO_INCREMENT,
    course_name VARCHAR(100) NOT NULL,
    teacher_id INT,
    credits INT CHECK (credits > 0),
    tuition_fee DECIMAL(10,2) CHECK (tuition_fee >= 0),
    FOREIGN KEY (teacher_id) REFERENCES teachers(teacher_id)
);

CREATE TABLE students (
    student_id INT PRIMARY KEY AUTO_INCREMENT,
    full_name VARCHAR(100) NOT NULL,
    date_of_birth DATE,
    gender ENUM('Male', 'Female', 'Other')
);

CREATE TABLE enrollments (
    enrollment_id INT PRIMARY KEY AUTO_INCREMENT,
    student_id INT NOT NULL,
    course_id INT NOT NULL,
    date DATE,
    score DECIMAL(4,2),
    FOREIGN KEY (student_id) REFERENCES students(student_id),
    FOREIGN KEY (course_id) REFERENCES courses(course_id)
);

INSERT INTO teachers (full_name, salary) VALUES
('Nguyen Van A - IT', 1000),
('Tran Thi B - Business', 1200),
('Le Van C - IT', 1100);

INSERT INTO courses (course_name, teacher_id, credits, tuition_fee) VALUES
('SQL Basics', 1, 3, 500),
('Advanced Java', 1, 4, 700),
('Marketing 101', 2, 3, 600),
('Data Structures', 3, 4, 800),
('Web Development', 3, 3, 650),
('Soft Skills', NULL, 2, 300);

INSERT INTO students (full_name, date_of_birth, gender) VALUES
('Nguyen Minh Anh', '2000-01-01', 'Male'),
('Tran Thu Ha', '2001-02-02', 'Female'),
('Le Quang Huy', '2000-03-03', 'Male'),
('Pham Ngoc Lan', '2001-04-04', 'Female'),
('Hoang Gia Bao', '2000-05-05', 'Male'),
('Do Thi Mai', '2001-06-06', 'Female'),
('Vu Tuan Kiet', '2000-07-07', 'Male'),
('Bui Thanh Truc', '2001-08-08', 'Female'),
('Dang Minh Khoa', '2000-09-09', 'Male'),
('Phan Thao Nguyen', '2001-10-10', 'Female');

INSERT INTO enrollments (student_id, course_id, date, score) VALUES
(1,1,'2025-01-01',8.5),
(2,1,'2025-01-02',7.0),
(3,2,'2025-01-03',9.0),
(4,2,'2025-01-04',6.5),
(5,3,'2025-01-05',8.0),
(6,3,'2025-01-06',7.5),
(7,4,'2025-01-07',9.5),
(8,4,'2025-01-08',8.5),
(9,5,'2025-01-09',7.0),
(10,5,'2025-01-10',6.0),
(1,2,'2025-01-11',8.0),
(2,3,'2025-01-12',7.5),
(3,4,'2025-01-13',NULL),
(4,5,'2025-01-14',NULL),
(5,1,'2025-01-15',9.0);

UPDATE teachers
SET salary = salary * 1.10
WHERE full_name LIKE '%IT%';