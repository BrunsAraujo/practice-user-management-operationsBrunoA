-- Inserts new user data
INSERT INTO users (username, firstName, lastName, age) VALUES ('dlee', 'David', 'Lee', 19);
INSERT INTO users (username, firstName, lastName, age) VALUES ('ejones', 'Eve', 'Jones', 30);
INSERT INTO users (username, firstName, lastName, age) VALUES ('fkim', 'Frank', 'Kim', 15);
INSERT INTO users (username, firstName, lastName, age) VALUES ('gwhite', 'Grace', 'White', 22);
INSERT INTO users (username, firstName, lastName, age) VALUES ('hwang', 'Henry', 'Wang', 19);
INSERT INTO users (username, firstName, lastName, age) VALUES ('ijones', 'Ivy', 'Jones', 50);
INSERT INTO users (username, firstName, lastName, age) VALUES ('jdoe', 'John', 'Doe', 65);
INSERT INTO users (username, firstName, lastName, age) VALUES ('klee', 'Kevin', 'Lee', 62);
INSERT INTO users (username, firstName, lastName, age) VALUES ('lchen', 'Linda', 'Chen', 24);
INSERT INTO users (username, firstName, lastName, age) VALUES ('mlee', 'Michael', 'Lee', 29);
INSERT INTO users (username, firstName, lastName, age) VALUES ('nkim', 'Nancy', 'Kim', 18);
INSERT INTO users (username, firstName, lastName, age) VALUES ('ojohnson', 'Oscar', 'Johnson', 40);
INSERT INTO users (username, firstName, lastName, age) VALUES ('pchen', 'Peter', 'Chen', 55);
INSERT INTO users (username, firstName, lastName, age) VALUES ('qwang', 'Quincy', 'Wang', 28);
INSERT INTO users (username, firstName, lastName, age) VALUES ('rjones', 'Rachel', 'Jones', 37);
INSERT INTO users (username, firstName, lastName, age) VALUES ('slee', 'Sam', 'Lee', 21);
INSERT INTO users (username, firstName, lastName, age) VALUES ('tkim', 'Tina', 'Kim', 26);
INSERT INTO users (username, firstName, lastName, age) VALUES ('bdrums', 'bruns', 'Drums', 42);
-- Prints all users - Select all users
SELECT * FROM testdb.users;

-- Updates firstName Jhon to Jane (Modify existing user name)
UPDATE users SET firstNAme = 'Jane', lastName = 'Doe' WHERE username = 'jdoe';
 
-- Deletes from users usrname jdoe (delete specific user)
DELETE FROM users WHERE username = 'jdoe';

-- Turns off save mode (done to enable delete)
SET sql_safe_updates=0;

-- Enables safemode 
SET sql_safe_updates=1;

-- Lists users with last name Doe (retrieve user by last name)
SELECT firstName, lastName FROM users WHERE lastName = 'Doe';

-- Lists all users first name and last name 
SELECT firstName AS First, lastName as Last FROM users;

-- retrieve a user by compond condition using AND
SELECT * FROM users WHERE lastName = 'Doe' AND firstName = 'John';

-- -- retrieve a user by compond condition using OR
SELECT * FROM users WHERE lastName = 'Doe' OR firstName = 'John';

-- -- retrieve a user by compond condition using AND NOT
SELECT * FROM users WHERE lastName = 'Doe' AND NOT firstName = 'John';

-- Lists all users adding 10 years to the users age
SELECT username, age + 10 AS ageIn10Years FROM users;

-- It concats firstName and lastName listing together without space in between the first and last name
SELECT concat(firstName, '', lastName) AS fullName FROM users;

-- Lists all usrs in decesing order of age
SELECT * FROM users ORDER BY age DESC;

-- Lists all users in ascending alphabetical order by lastName
SELECT * FROM users ORDER BY lastName ASC, firstName ASC;

-- Lists users with ID from 2-5 since 1Jdoe was deleted
SELECT*FROM users LIMIT 5;

-- lists users from 7-12 because jdoe was deleted was deleted
SELECT*FROM users LIMIT 5 offset 5;

-- Lists users in ascending order
SELECT*FROM users ORDER BY lastName ASC LIMIT 10 OFFSET 20;