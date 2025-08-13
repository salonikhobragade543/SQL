-- To get subtotals and grand totals use ROLLUP

SELECT gender, COUNT(*) AS total_users
FROM users
GROUP BY gender WITH ROLLUP;


--  some more operations

-- 1. Add a Column to an Existing Table
ALTER TABLE users
ADD COLUMN city VARCHAR(100);

-- 2 LIMIT with OFFSET
SELECT * FROM users
ORDER BY id
LIMIT 5 OFFSET 10;

-- 3 DISTINCT Keyword
SELECT DISTINCT gender FROM users;

-- 4 TRUNCATE Keyword
TRUNCATE TABLE users;

-- 5 CHANGE vs MODIFY Column
ALTER TABLE users
CHANGE COLUMN city location VARCHAR(150);

