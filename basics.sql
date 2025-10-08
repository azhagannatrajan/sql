-- CREATE TABLE student(
-- id INT PRIMARY KEY,
-- name VARCHAR(100),
-- mail VARCHAR(100),
-- phone VARCHAR(10)
-- );
-- INSERT INTO student (id, name, phone, mail)
-- VALUES
-- ('1', 'Azhagan', '7010728864', 'azhagan.natrajan@fssa.freshworks.com'),
-- ('2', 'Dhanush Kumar', '9080915996', 'dhanush.mahalingam@fssa.freshworks.com'),
-- ('3', 'Venkadesh', '6382183590', 'venkadesh.sakthivel@fssa.freshworks.com'),
-- ('4', 'Mahesh', '6379095634', 'Mahesh.mariappan@fssa.freshworks.com'),
-- ('5', 'Kamalesh', '9677085823', 'kamalesh.elumalai@fssa.freshworks.com'),
-- ('6', 'Alice Mary Suresh Kumar ', '9443544119', 'alice.kumar@fssa.freshworks.com'),
-- ('7', 'Anuja Ganesh Bagavathiammal', '9597103668', 'anuja.bagavathiammal@fssa.freshworks.com'),
-- ('8', 'Sabari Krishnan Ratheesh Kumar', '8075466940', ' sabari.kumar@fssa.freshworks.com'),
-- ('9', 'Saravana Perumal Selvam', '8248593303', 'saravana.selvam@fssa.freshworks.com'),
-- ('10','Shajan Shiva Mailajana Bahavan', '9788934044', 'shajan.bahavan@fssa.freshworks.com'),
-- ('11','Hariharan Ravi', '9873251909', 'hariharan.ravi@fssa.freshworks.com'),
-- ('12','Rajan Viyakustudentslam', '8807170622', 'rajan.viyakulam@fssa.freshworks.com'),
-- ('13','Aswin Rajasekar Kasi Durai', '7418995677', 'aswinrajasekar.durai@fssa.freshworks.com'),
-- ('14','Narayanan Geddi Raghavan', '9176872904', 'narayanan.raghavan@fssa.freshworks,com');
SELECT * FROM student;

-- ALTER TABLE student
-- ADD COLUMN card_status BOOLEAN DEFAULT false;

-- UPDATE student
-- SET card_status = 'true'
-- WHERE id = 1;

-- UPDATE student
-- SET card_status = 'true'
-- WHERE id = 3;

-- UPDATE student
-- SET card_status = 'true'
-- WHERE id = 5;

-- UPDATE student
-- SET card_status = 'true'
-- WHERE id = 7;

-- UPDATE student
-- SET card_status = 'true'
-- WHERE id = 9;

-- UPDATE student
-- SET card_status = 'true'
-- WHERE id = 11;

-- UPDATE student
-- SET card_status = 'true'
-- WHERE id = 13;

-- SELECT * FROM student
-- WHERE card_status IS true;

-- TRUNCATE student

INSERT INTO student (id, name, mail, phone,card_status)
VALUES 
('1', 'Azhagan', 'azhagan@gmail.com', '9876543210', true),
('2', 'Bruce', 'bruce@gmail.com', '7010728862', false),
('3', 'thor', 'thor@gmail.com', '7010728864', true),
('4', 'Superman', 'superman@gmail.com', '7010728865', true),
('5', 'batman', 'batman@gmail.com', '7010728867', false);

ALTER COLUMN student
ADD COLUMN sqd_no 

