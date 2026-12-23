SELECT * FROM users;
SELECT * FROM client;
SELECT * FROM freelancer;
SELECT * FROM admin;
SELECT * FROM contract;
SELECT * FROM milestone;
SELECT * FROM subtask;
SELECT * FROM transactions;

-- Display freelancer names and their costing.--
SELECT uname, costing
FROM users
JOIN freelancer
ON users.uid = freelancer.uid;

-- Display all completed transactions. --
SELECT *
FROM transactions
WHERE t_status = 'complete';


-- Find freelancers whose costing is either 1500, 2000 or 3000.--
SELECT *
FROM freelancer
WHERE costing IN (1500, 2000, 3000);

-- AGGREGATE FUNCTIONS --

SELECT MAX(costing) AS highest_costing
FROM freelancer;

SELECT MIN(costing) AS lowest_costing
FROM freelancer;

SELECT AVG(rating) AS average_rating
FROM freelancer;

SELECT SUM(budget) AS total_budget
FROM contract;

SELECT COUNT(*) AS total_freelancers
FROM freelancer;

SELECT user_type, COUNT(*) AS total
FROM users
GROUP BY user_type;

SELECT client_id, COUNT(*) AS total_contracts
FROM contract
GROUP BY client_id;

SELECT experience, COUNT(*) AS total_freelancers
FROM freelancer
WHERE rating > 4.5
GROUP BY experience;

-- JOINS -- 

-- innerjoin --
SELECT users.uname, freelancer.costing
FROM users
INNER JOIN freelancer
ON users.uid = freelancer.uid;

-- leftjoin --
SELECT client.c_name, contract.c_details
FROM client
LEFT JOIN contract
ON client.client_id = contract.client_id;

-- rightjoin --
SELECT client.c_name, contract.c_details
FROM client
RIGHT JOIN contract
ON client.client_id = contract.client_id;

-- SUBQUERIES --
-- Find the freelancer having the highest costing. --
SELECT *
FROM freelancer
WHERE costing = (
    SELECT MAX(costing)
    FROM freelancer
);


-- Find freelancers whose costing is greater than the average costing. --
SELECT *
FROM freelancer
WHERE costing > (
    SELECT AVG(costing)
    FROM freelancer
);

-- Find the second-highest freelancer costing. --
SELECT MAX(costing) AS second_highest
FROM freelancer
WHERE costing < (
    SELECT MAX(costing)
    FROM freelancer
);

-- Find the name of the freelancer having the second-highest costing.--
SELECT u.uname, f.costing
FROM users u
JOIN freelancer f
ON u.uid = f.uid
WHERE f.costing = (
    SELECT MAX(costing)
    FROM freelancer
    WHERE costing < (
        SELECT MAX(costing)
        FROM freelancer
    )
);

-- UPDATE QUERIES --
UPDATE freelancer
SET rating = 4.9
WHERE f_id = 1;

UPDATE freelancer
SET costing = costing + 500
WHERE f_id = 1;

UPDATE milestone
SET status = 'complete'
WHERE milestone_id = 1;

UPDATE transactions
SET t_status = 'pending'
WHERE tid = 1;

-- DELETE QUERIES --
DELETE FROM freelancer
WHERE f_id = 1;

DELETE FROM users
WHERE uid = 1;

DELETE FROM subtask
WHERE subtask_id = 1;

-- ALTER TABLE QUERIES --
ALTER TABLE users
ADD address VARCHAR(200);

ALTER TABLE users
MODIFY uname VARCHAR(150);

ALTER TABLE users
RENAME COLUMN uname TO user_name;

ALTER TABLE users
DROP COLUMN address;























