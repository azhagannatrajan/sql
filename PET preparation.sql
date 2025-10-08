create database practice;

-- Users table
CREATE TABLE users (
    user_id SERIAL PRIMARY KEY,
    username VARCHAR(50) NOT NULL,
    email VARCHAR(100) UNIQUE NOT NULL,
    city VARCHAR(50)
);

-- Posts table
CREATE TABLE posts (
    post_id SERIAL PRIMARY KEY,
    user_id INT REFERENCES users(user_id),
    title VARCHAR(100),
    content TEXT,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

-- Comments table
CREATE TABLE comments (
    comment_id SERIAL PRIMARY KEY,
    post_id INT REFERENCES posts(post_id),
    user_id INT REFERENCES users(user_id),
    content TEXT,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);


-- Insert Users
INSERT INTO users (username, email, city) VALUES
('Alice', 'alice@example.com', 'Bangalore'),
('Bob', 'bob@example.com', 'Chennai'),
('Charlie', 'charlie@example.com', 'Bangalore'),
('David', 'david@example.com', 'Hyderabad'),
('Eva', 'eva@example.com', 'Chennai');



-- Insert Posts
INSERT INTO posts (user_id, title, content, created_at) VALUES
(1, 'Hello World', 'This is my first post!', '2025-09-01 10:00:00'),
(2, 'Learning SQL', 'Postgres is fun to learn.', '2025-09-02 11:30:00'),
(3, 'Foodie Life', 'I love biryani!', '2025-09-03 14:45:00'),
(1, 'Tech Trends', 'AI is changing everything.', '2025-09-04 09:20:00'),
(4, 'Travel Diaries', 'Visited Goa recently.', '2025-09-05 16:10:00');

-- SELECT * FROM posts;

-- Insert Comments
INSERT INTO comments (post_id, user_id, content, created_at) VALUES
(1, 2, 'Nice post Alice!', '2025-09-01 11:00:00'),
(1, 3, 'Welcome to social media!', '2025-09-01 12:15:00'),
(2, 1, 'Yes, SQL is powerful!', '2025-09-02 12:00:00'),
(2, 5, 'Totally agree Bob.', '2025-09-02 13:30:00'),
(3, 4, 'Biryani is love ❤️', '2025-09-03 15:10:00'),
(4, 2, 'AI is everywhere now!', '2025-09-04 10:00:00'),
(5, 1, 'Goa is amazing!', '2025-09-05 17:00:00'),
(5, 3, 'I want to go too!', '2025-09-05 18:20:00'),
(4, 5, 'Interesting thoughts!', '2025-09-04 11:00:00'),
(3, 2, 'Yes, biryani forever!', '2025-09-03 16:30:00');

SELECT * FROM users;

-- question 1
-- Retrieve all usernames and their cities.
SELECT username, city FROM users;

-- question 2
-- Get the titles of all posts made by user Alice.
SELECT p.title FROM posts p
JOIN users u ON p.user_id = u.user_id
WHERE username = 'Alice';

-- question 3
-- Find the total number of users.
SELECT COUNT(*)
FROM users;

-- question 4
-- Show all comments made on post 2.
SELECT content FROM comments
WHERE post_id = 2;

-- question 5
-- List distinct cities where users live.
SELECT DISTINCT city FROM users;

-- Level 2

-- task 1
-- Retrieve posts along with the username of the author.
SELECT users.username, posts.content, posts.title FROM users
RIGHT JOIN posts
ON posts.user_id = users.user_id

-- task 2 
-- Retrieve posts along with the username of the author.
SELECT username, COUNT(post_id) AS post_count
FROM users AS u
LEFT JOIN posts AS p ON p.user_id = u.user_id
GROUP BY username;

-- task 3
-- Find the total number of comments made by each user.
SELECT username, COUNT(post_id) AS no_of_post
FROM users 
LEFT JOIN comments ON comments.user_id = users.user_id
GROUP BY username;

-- task 4
-- Get all users who have posted at least one comment.
SELECT users.username, COUNT(comment_id)
FROM comments
INNER JOIN users ON comments.user_id = users.user_id 
GROUP BY username

-- task 5
-- Retrieve comments along with the post title they belong to.





-- Level 3
-- Task 1
-- Find users who have never created a post
SELECT u.username, p.post_id
FROM users u 
LEFT JOIN posts p ON u.user_id = p.user_id;

-- Task 2
-- Find the post(s) with the earliest created date.
SELECT u.username, p.created_at FROM users u
LEFT JOIN posts p ON u.user_id = p.user_id
ORDER BY created_at ASC
LIMIT 1;

-- Task 3
-- Get users who commented on their own post.
SELECT * FROM 


-- Task 4
