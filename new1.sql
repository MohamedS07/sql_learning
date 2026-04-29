SELECT s.student_name, e.course
FROM student s
INNER JOIN enrollment e
ON s.student_id = e.student_id

SELECT s.student_name, e.course
FROM student s
LEFT JOIN enrollment e
ON s.student_id = e.student_id

SELECT s.student_name, e.course
FROM student s
RIGHT JOIN enrollment e
ON s.student_id = e.student_id

SELECT s.student_name, e.course
FROM student s
OUTER JOIN enrollment e
ON s.student_id = e.student_id

SELECT s.student_name, e.course
FROM student s
CROSS JOIN enrollment e

SELECT s.student_name, e.course
FROM student s
LEFT JOIN enrollment e
ON s.student_id = e.student_id
WHERE e.course IS NULL

SELECT e.course
FROM enrollment e
LEFT JOIN student s
ON e.student_id = s.student_id
WHERE s.student_id IS NULL;



 






