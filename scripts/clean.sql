-- Check how many "disordered" dirty data entries are in the database.
SELECT COUNT(*) 
FROM ab_data
WHERE (group = 'treatment' AND landing_page = 'old_page')
   OR (group = 'control' AND landing_page = 'new_page');

-- Create a clean Table that only retains the correctly distributed records.
CREATE TABLE ab_data_cleaned AS
SELECT * 
FROM ab_data
WHERE (group = 'treatment' AND landing_page = 'new_page')
   OR (group = 'control' AND landing_page = 'old_page');

-- Handle duplicate user_id (keep only the first record for that user, or delete duplicate users directly).
DELETE FROM ab_data_cleaned 
WHERE user_id IN (
    SELECT user_id 
    FROM (
        SELECT user_id 
        FROM ab_data_cleaned 
        GROUP BY user_id 
        HAVING COUNT(*) > 1
    ) AS duplicates
);
