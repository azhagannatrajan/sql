CREATE DATABASE std_mgmt

CREATE TABLE Classes (
class_id SERIAL PRIMARY KEY,
class_name VARCHAR(50) NOT NULL,
section CHAR(1) NOT NULL
);

CREATE TABLE Teachers (
teacher_id SERIAL PRIMARY KEY,
teacher_name VARCHAR(100) NOT NULL,
subject VARCHAR(50),
hire_date DATE
);

CREATE TABLE Students (
student_id SERIAL PRIMARY KEY,
student_name VARCHAR(100) NOT NULL,
gender VARCHAR(10),
dob DATE,
class_id INT REFERENCES Classes(class_id)
);

CREATE TABLE Marks (
mark_id SERIAL PRIMARY KEY,
student_id INT REFERENCES Students(student_id),
subject VARCHAR(50),
marks INT CHECK(marks BETWEEN 0 AND 100)
);

-- Insert Query
-- Classes
INSERT INTO Classes (class_name, section) VALUES
('Grade 8', 'A'),
('Grade 9', 'B'),
('Grade 10', 'A');

-- Teachers
INSERT INTO Teachers (teacher_name, subject, hire_date) VALUES
('Suresh Kumar', 'Mathematics', '2018-06-10'),
('Anita Sharma', 'Science', '2019-08-15'),
('Ravi Kumar', 'English', '2020-05-22');

-- Students
INSERT INTO Students (student_name, gender, dob, class_id) VALUES
('Arjun Sharma', 'Male', '2010-05-10', 1),
('Divya Nair', 'Female', '2009-03-18', 2),
('Karthik Raj', 'Male', '2008-07-25', 3),
('Meera Iyer', 'Female', '2009-12-05', 1),
('Rohit Kumar', 'Male', '2010-01-15', 2);

-- Marks
INSERT INTO Marks (student_id, subject, marks) VALUES
(1, 'Mathematics', 85),
(1, 'Science', 78),
(2, 'English', 90),
(2, 'Mathematics', 88),
(3, 'Science', 92),
(4, 'English', 80),
(5, 'Science', 75);

-- Task 1
-- Show all class names and their sections.
SELECT class_name, section FROM classes

-- Task 2
-- List all teachers and their subjects
SELECT teacher_name, subject FROM teachers

-- Task 3
-- Display all students who are male.
SELECT student_name, gender FROM students
WHERE gender = 'Male';

-- Task 4
-- Show all subjects and marks scored by student_id = 1.
SELECT s.student_name,m.subject, m.marks  
FROM marks m
LEFT JOIN students s ON s.student_id = m.student_id
WHERE s.student_id = 1;

-- task 5
-- List all students born after 2009.
SELECT student_name, dob 
FROM students
WHERE dob > '2009-12-05';

-- Task 6
-- Count the total number of students in the school
SELECT COUNT(*) AS total_strength 
FROM students

-- Task 7
--  Find the average marks scored in Science.
SELECT m.subject ,AVG(m.marks) 
FROM marks m
WHERE m.subject = 'Science'
GROUP BY m.subject;

-- Task 8
-- Show all students with marks above 80.
SELECT s.student_name, m.subject, m.marks
FROM marks m
JOIN students s ON s.student_id = m.student_id
WHERE m.marks > 80;

-- Task 9
 

-- Task 10
-- Find the highest marks scored in each subject.
SELECT subject, MAX(marks)
FROM marks
GROUP BY subject

-- Task 11
-- Show the class and number of students in each class.
SELECT c.class_name, COUNT(s.student_name) 
FROM classes c 
JOIN students s ON s.class_id = c.class_id
GROUP BY c.class_name


-- Task 12
-- Find students who have scored below 80 marks.
SELECT s.student_name, m.subject, m.marks
FROM marks m
JOIN students s ON s.student_id = m.student_id
WHERE m.marks < 80;