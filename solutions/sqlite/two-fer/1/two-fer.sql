-- Schema: CREATE TABLE "twofer" ("input" TEXT, "response" TEXT);
-- Task: update the twofer table and set the response based on the input.
-- Update the response based on whether input is NULL or empty
UPDATE twofer
SET response = 
    CASE
        WHEN input IS NULL OR TRIM(input) = '' THEN 'One for you, one for me.'
        ELSE 'One for ' || input || ', one for me.'
    END;