
--CREATE DATABASE academy;

CREATE TABLE students
(id INT PRIMARY KEY,
name VARCHAR(50),
email VARCHAR(255) UNIQUE,
phone VARCHAR(255),
section CHAR(1) DEFAULT 'B');

SELECT * FROM students;

DROP TABLE students;

INSERT INTO students (id,name,email,phone
) VALUES 
(1,'Alice Mary Suresh Kumar ','alice.kumar@fssa.freshworks.com','9443544119'),
(2,'Anu Bramikha Benjamin','anu.benjamin@fssa.freshworks.com','9080038073'),
(3,'Anuja Ganesh Bagavathiammal','anuja.bagavathiammal@fssa.freshworks.com','9597103668'),
(4,'Aswin Rajasekar Kasi Durai','aswinrajasekar.durai@fssa.freshworks.com','7418995677'),
(5,'Azhagan Natrajan','azhagan.natrajan@fssa.feshworks.com','7010728864'),
(6,'Balaji Esakkimuthu','balaji.esakkimuthu@fssa.freshworks.com','9489863240'),
(7,'Deepika Iyyappan','deepika.iyyappan@fssa.freshworks.com','9791660264'),
(8,'Dhanush Kumar Mahalingam','dhanush.mahalingam@fssa.freshworks.com','9080915996'),
(9,'Hariharan Ravi','hariharan.ravi@fssa.freshworks.com','9873251909'),
(10,'Irfana Nasrin Mohamed Sathik','irfana.sathik@fssa.freshworks.com','8015956559'),
(11,'Kamalesh Elumalai','kamalesh.elumalai@fssa.freshworks.com','9677085823'),
(12,'Mahesh Mariappan','mahesh.mariappan@fssa.freshworks.com','7418995677'),
(13,'Mohamed Idrish Syed Abuthair','mohamed.abuthair@fssa.freshworks.com','9994543851'),
(14,'Mohammed Ibrahim Asmathulla','mohammed.asmathulla@fssa.freshworks.com','9080109060'),
(15,'Nandhini Babu','nandhini.babu@fssa.freshworks.com','8438056679'),
(16,'Hanisha','hanisha@fssa.freshworks.com','67575753763')

CREATE TABLE coaches
(id INT PRIMARY KEY,
name VARCHAR(50),
email VARCHAR(255),
Sect VARCHAR(15),
FOREIGN KEY (sec) REFERENCES students(sec)
);


A
DROP TABLE students;
