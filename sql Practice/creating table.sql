create database startsql;

use startsql;

-- Create a Table 
CREATE TABLE users (
    id INT AUTO_INCREMENT PRIMARY KEY,
    name VARCHAR(100) NOT NULL,
    email VARCHAR(100) UNIQUE NOT NULL,
    gender ENUM('Male', 'Female', 'Other'),
    date_of_birth DATE,
    Salary INT,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);


-- drop database
DROP DATABASE startsql;

-- selecting a table
SELECT * FROM users;

-- select specific col
SELECT name, email FROM users;

-- rename
RENAME TABLE users TO customers;

-- rename back
RENAME TABLE customers TO users;

-- alter = modifying an existing table
ALTER TABLE users ADD COLUMN is_active BOOLEAN DEFAULT TRUE;

-- drop column
ALTER TABLE users DROP COLUMN is_active;

-- modify column
ALTER TABLE users MODIFY COLUMN name VARCHAR(150);

-- moving column to 1st position
ALTER TABLE users MODIFY COLUMN email VARCHAR(100) FIRST;

-- move a col after anothetr col
ALTER TABLE users MODIFY COLUMN gender ENUM('Male', 'Female', 'Other') AFTER name;

