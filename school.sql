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
 
-- ======================================== 
-- Insert Data 
-- ======================================== 
 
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
-- query 1
SELECT class_name,section FROM Classes;

-- query 2
SELECT teacher_name,subject FROM Teachers;

-- query 3
SELECT * FROM Students 
WHERE gender = 'Male';

-- query 4
SELECT * FROM Marks 
WHERE student_id = 1;

-- query 5
SELECT * FROM Students 
WHERE dob >= '2009-03-18';

-- query 6
SELECT COUNT(*) AS total_students FROM Students;

-- query 7
SELECT subject,AVG(marks) AS average_in_science FROM Marks
WHERE subject = 'Science'
GROUP BY subject;

-- query 8
SELECT s.student_name,m.subject,m.marks FROM Students s
JOIN Marks m
ON s.student_id = m.student_id
WHERE m.marks > 80;

-- query 9
SELECT s.student_name , c.class_name FROM Students s
JOIN Classes c
ON s.class_id = c.class_id;

-- query 10
SELECT subject, MAX(marks) FROM Marks
GROUP BY subject;

-- query 11
SELECT c.class_name,COUNT(s.student_id) AS num_of_students FROM Classes c
JOIN Students s
ON c.class_id = s.class_id
GROUP BY c.class_name;

-- query 12
SELECT s.student_name,m.marks FROM Students s
JOIN Marks m
ON s.student_id = m.student_id
WHERE m.marks < 80;
