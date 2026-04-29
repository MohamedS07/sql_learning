-- CREATE TABLE users (
-- user_id SERIAL PRIMARY KEY,
-- username VARCHAR (25),
-- Email VARCHAR (40)
-- )

-- CREATE TABLE projects(
-- project_id SERIAL PRIMARY KEY,
-- Project_name VARCHAR (50),
-- user_id INT,
-- CONSTRAINT user_project_fk FOREIGN KEY (user_id)
-- REFERENCES users(user_id)
-- )

-- CREATE TABLE tags(
-- tag_id SERIAL PRIMARY KEY,
-- tag_name VARCHAR (15)
-- )
-- CREATE TABLE tasks(
-- task_id SERIAL PRIMARY KEY,
-- task_name VARCHAR (30),
-- project_id INT,
-- status VARCHAR (20),
-- due_date DATE,
-- tags INT,
-- CONSTRAINT project_task_fk FOREIGN KEY (project_id)
-- REFERENCES projects(project_id),
-- CONSTRAINT tag_task_fk FOREIGN KEY (tags)
-- REFERENCES tags(tag_id)
-- )
SELECT * FROM projects

-- INSERT INTO users (username,email_id) VALUES
-- ('Alice','alice@email.com'),
-- ('Bob','bob@email.com'),
-- ('Charlie','charlie@email.com')

-- INSERT INTO projects (project_name,user_id) VALUES
-- ('Work Projects',1),
-- ('Personal Goals',1),
-- ('Shopping List',2),
-- ('Travel Plans',3)

-- INSERT INTO tags (tag_name) VALUES
-- ('Work'),
-- ('Personal'),
-- ('Health'),
-- ('Urgent'),
-- ('Travel')

INSERT INTO tasks (task_name,project_id,status,due_date,tags) VALUES
('Finish report',1,'In Progress','2025-09-25',1),
('Prepare slides',1,'Pending','2025-09-28',1),
('Morning workout',2,'Done','2025-09-21',2),
('Buy groceries',3,'Pending','2025-09-23',2),
('Book hotel',4,'In Progress','2025-09-30',5),
('Renew passport',4,'Pending','2025-10-23',5)