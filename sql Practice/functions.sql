-- 1. Aggregate Functions
SELECT COUNT(*) FROM users;

-- Count users who are Female
SELECT COUNT(*) FROM users WHERE gender = 'Female';

-- MIN() and MAX()
SELECT MIN(salary) AS min_salary, MAX(salary) AS max_salary FROM users;

-- SUM()
SELECT SUM(salary) AS total_payroll FROM users;

-- AVG()
SELECT AVG(salary) AS avg_salary FROM users;

-- Grouping with GROUP BY
SELECT gender, AVG(salary) AS avg_salary
FROM users
GROUP BY gender;

-- 2. String Functions
SELECT name, LENGTH(name) AS name_length FROM users;

-- LOWER() and UPPER()
SELECT name, LOWER(name) AS lowercase_name FROM users;
SELECT name, UPPER(name) AS uppercase_name FROM users;

-- CONCAT()
SELECT CONCAT(name, ' <', email, '>') AS user_contact FROM users;

-- 3. Date Functions
SELECT NOW();

-- YEAR(), MONTH(), DAY()
-- Extract parts of date_of_birth
SELECT name, YEAR(date_of_birth) AS birth_year FROM users;

-- DATEDIFF()
SELECT name, DATEDIFF(CURDATE(), date_of_birth) AS days_lived FROM users;

-- TIMESTAMPDIFF()
SELECT name, TIMESTAMPDIFF(YEAR, date_of_birth, CURDATE()) AS age FROM users;

-- 4. Mathematical Functions
SELECT salary,
       ROUND(salary) AS rounded,
       FLOOR(salary) AS floored,
       CEIL(salary) AS ceiled
FROM users;

-- MOD()
SELECT id, MOD(id, 2) AS remainder FROM users;

-- 5. Conditional Functions
-- IF()
SELECT name, gender,
       IF(gender = 'Female', 'Yes', 'No') AS is_female
FROM users;

