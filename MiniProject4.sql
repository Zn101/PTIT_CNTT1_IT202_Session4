CREATE DATABASE OnlineLearning;
USE OnlineLearning;

CREATE TABLE Student (
    student_id INT PRIMARY KEY AUTO_INCREMENT,
    full_name VARCHAR(100) NOT NULL,
    birth_date DATE NOT NULL,
    email VARCHAR(100) NOT NULL UNIQUE
);

CREATE TABLE Instructor (
    instructor_id INT PRIMARY KEY AUTO_INCREMENT,
    full_name VARCHAR(100) NOT NULL,
    email VARCHAR(100) NOT NULL UNIQUE
);

CREATE TABLE Course (
    course_id INT PRIMARY KEY AUTO_INCREMENT,
    course_name VARCHAR(100) NOT NULL,
    description VARCHAR(255),
    total_sessions INT NOT NULL CHECK (total_sessions > 0),
    instructor_id INT NOT NULL,
    FOREIGN KEY (instructor_id) REFERENCES Instructor(instructor_id)
);

CREATE TABLE Enrollment (
    student_id INT NOT NULL,
    course_id INT NOT NULL,
    enroll_date DATE NOT NULL,
    PRIMARY KEY (student_id, course_id),
    FOREIGN KEY (student_id) REFERENCES Student(student_id),
    FOREIGN KEY (course_id) REFERENCES Course(course_id)
);

CREATE TABLE Result (
    student_id INT NOT NULL,
    course_id INT NOT NULL,
    mid_score DECIMAL(3,1) CHECK (mid_score BETWEEN 0 AND 10),
    final_score DECIMAL(3,1) CHECK (final_score BETWEEN 0 AND 10),
    PRIMARY KEY (student_id, course_id),
    FOREIGN KEY (student_id, course_id)
        REFERENCES Enrollment(student_id, course_id)
);

INSERT INTO Student (full_name, birth_date, email) VALUES
('Nguyen Van A', '2003-05-10', 'a@student.edu'),
('Tran Thi B', '2002-08-15', 'b@student.edu'),
('Le Van C', '2003-01-20', 'c@student.edu'),
('Pham Thi D', '2001-12-01', 'd@student.edu'),
('Hoang Van E', '2002-03-25', 'e@student.edu');

INSERT INTO Instructor (full_name, email) VALUES
('Dr. Nguyen', 'nguyen@uni.edu'),
('Dr. Tran', 'tran@uni.edu'),
('Dr. Le', 'le@uni.edu'),
('Dr. Pham', 'pham@uni.edu'),
('Dr. Hoang', 'hoang@uni.edu');

INSERT INTO Course (course_name, description, total_sessions, instructor_id) VALUES
('Database Basics', 'Introduction to SQL', 30, 1),
('Web Programming', 'HTML, CSS, JS', 40, 2),
('Java Programming', 'OOP with Java', 35, 3),
('Python Programming', 'Python for beginners', 30, 4),
('Software Engineering', 'SDLC and UML', 25, 5);

INSERT INTO Enrollment (student_id, course_id, enroll_date) VALUES
(1, 1, '2025-01-10'),
(1, 2, '2025-01-11'),
(2, 1, '2025-01-10'),
(3, 3, '2025-01-12'),
(4, 4, '2025-01-13'),
(5, 5, '2025-01-14');

INSERT INTO Result (student_id, course_id, mid_score, final_score) VALUES
(1, 1, 7.5, 8.0),
(1, 2, 8.0, 8.5),
(2, 1, 6.5, 7.0),
(3, 3, 7.0, 7.5),
(4, 4, 8.5, 9.0);

UPDATE Student
SET email = 'new_a@student.edu'
WHERE student_id = 1;

UPDATE Course
SET description = 'Advanced SQL and Database Design'
WHERE course_id = 1;

UPDATE Result
SET final_score = 9.0
WHERE student_id = 1 AND course_id = 1;

DELETE FROM Result
WHERE student_id = 5 AND course_id = 5;

DELETE FROM Enrollment
WHERE student_id = 5 AND course_id = 5;

SELECT * FROM Student;

SELECT * FROM Instructor;

SELECT * FROM Course;

SELECT
    s.full_name,
    c.course_name,
    e.enroll_date
FROM Enrollment e
JOIN Student s ON e.student_id = s.student_id
JOIN Course c ON e.course_id = c.course_id;

SELECT
    s.full_name,
    c.course_name,
    r.mid_score,
    r.final_score
FROM Result r
JOIN Student s ON r.student_id = s.student_id
JOIN Course c ON r.course_id = c.course_id;
