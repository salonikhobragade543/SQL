use startsql;

-- Viewing Indexes on a Table
SHOW INDEXES FROM users;

-- Creating a Single-Column Index
CREATE INDEX idx_email ON users(email);

-- Creating a Multi-Column Index
CREATE INDEX idx_gender_salary ON users(gender, salary);

SELECT * FROM users
WHERE gender = 'Female' AND salary > 70000;

-- Dropping an Index
DROP INDEX idx_email ON users;

