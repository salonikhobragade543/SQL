use startsql;

CREATE VIEW high_salary_users AS
SELECT id, name, salary
FROM users
WHERE salary > 70000;

-- Querying the View
SELECT * FROM high_salary_users;

-- Demonstrating That a View is Always Up-To-Date
-- Step 1: View before update
SELECT * FROM high_salary_users;

-- Step 2: Update a user's salary
UPDATE users
SET salary = 72000
WHERE name = 'Raj';

-- Step 3: Query the view again
SELECT * FROM high_salary_users;

-- Dropping a View
DROP VIEW high_salary_users;

