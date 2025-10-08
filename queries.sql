-- creating new database 
create database mgmt

-- creating users table
create table users(
	user_id SERIAL PRIMARY KEY,
	username VARCHAR(50),
	email VARCHAR(60)
)

-- creating project table
create table project(
	project_id SERIAL PRIMARY KEY,
	project_name VARCHAR(50),
	user_id INT -- FOREIGN KEY from user table
)

-- creating tags table
create table tags(
	tag_id SERIAL PRIMARY KEY,
	tag_name VARCHAR(50)
)

-- creating tasks table
create table tasks(
	task_id SERIAL PRIMARY KEY,
	task_name VARCHAR(60),
	project_id INT, -- FOREIGN KEY from project table
	status VARCHAR(50),
	due_date TIMESTAMP,
	tags_id INT --FOREIGN KEY form tags table
)

-- adding foreign key to project tabel
alter table project
add constraint project_user_fk foreign key (user_id) references users(user_id)

-- adding foreign key to tasks table
alter table tasks
add constraint task_project_fk foreign key (project_id) references project(project_id)

-- adding foreign key to tasks table
alter table tasks 
add constraint task_tag_fk foreign key (tags_id) references tags(tag_id)

-- inserting values into users table
insert into users (username, email)
values 
('Alice', 'alice@email.com'),
('Bob', 'bob@email.com'),
('Charlie', 'charlie@email.com');

-- inserting values into project table
insert into project (project_name, user_id)
values
('Work Projects', 1),
('Personal Goals', 1),
('Shopping list', 2),
('Travel Plans', 3);

-- inserting values into tags table
insert into tags (tag_name)
values
('Work'),
('Personal'),
('Health'),
('Urgent'),
('Travel');

-- changing datatype in tasks -> due_data to DATE
alter table tasks
alter column due_date type DATE;

-- inserting values into tasks table
insert into tasks (task_name, project_id, status, due_date, tags_id)
values
('Finish report', 1, 'In progress', '2025-09-25', 1),
('Prepare slides', 1, 'Pending', '2025-09-28', 1),
('Moring workout', 2, 'Done', '2025-09-21', 2),
('Buy groceries', 3, 'Pending', '2025-09-23', 2),
('Book hotel', 4, 'In Progress', '2025-09-30', 5),
('Renew passport', 4, 'Pending', '2025-10-05', 5);

-- viewing all table
select * from users
select * from project
select * from tasks
select * from tags
