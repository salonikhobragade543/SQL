-- update 1 column'
UPDATE users
SET name = 'Alicia'
WHERE id = 1;

-- update multiple column
UPDATE users
SET name = 'Robert', email = 'robert@example.com'
WHERE id = 2;

-- Without WHERE Clause(Warning)
-- UPDATE users
-- SET gender = 'Other';

-- eg
--  Change the name of the user with email aisha@example.com to Aisha Khan
UPDATE users
SET name = 'Aisha Khan'
WHERE email = 'aisha@example.com';


