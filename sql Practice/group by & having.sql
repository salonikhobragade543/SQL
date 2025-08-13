-- Average Salary by Gender

SELECT gender, AVG(salary) AS average_salary
FROM users
GROUP BY gender;

-- GROUP BY with COUNT
SELECT referred_by_id, COUNT(*) AS total_referred
FROM users
WHERE referred_by_id IS NOT NULL
GROUP BY referred_by_id;

-- HAVING Clause: Filtering Groups
-- average salary is greater than ₹75,000
SELECT gender, AVG(salary) AS avg_salary
FROM users
GROUP BY gender
HAVING AVG(salary) > 75000;

-- Groups with More Than 1 Referral
SELECT referred_by_id, COUNT(*) AS total_referred
FROM users
WHERE referred_by_id IS NOT NULL
GROUP BY referred_by_id
HAVING COUNT(*) > 1;





