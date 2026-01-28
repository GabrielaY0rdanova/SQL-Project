/* UNION Operators
Combine results sets of two or more SELECT statements into a single result set.
    - UNION: Remove duplicate rows
    - UNION ALL: includes all duplicate rows

!!! Note: Each SELECT statement within the UNION must have the same number of columns in the resuts sets with similar data types.

*/

SELECT *
FROM january_jobs;

SELECT *
FROM february_jobs;

SELECT *
FROM march_jobs;

/* UNION
Notes:
    - UNION - combines results from two or more SELECT statements
    - They need to have the same amount of columns and the data type must match

        SELECT column_name
        FROM table_one

        UNION -- combine the two tables

        SELECT column_name
        FROM table_two;

    - Gets rid of duplicate rows (unlike UNION ALL)
        --All rows are unique

*/

-- Gets jobs and companies from January
SELECT 
    job_title_short,
    company_id,
    job_location
FROM
    january_jobs

UNION

-- Gets jobs and companies from February
SELECT 
    job_title_short,
    company_id,
    job_location
FROM
    february_jobs

UNION

-- Gets jobs and companies from March
SELECT 
    job_title_short,
    company_id,
    job_location
FROM
    march_jobs

/* UNION ALL
Notes:
    - UNION ALL - combine the result of two or more SELECT statements
    - They need to have the same amount of columns and the data type must match

        SELECT column_name
        FROM table_one

        UNION ALL -- combine the two tables

        SELECT column_name
        FROM table_two;

    - Returns all rows, even duplicates (unlike UNION)
        -- Personal Note: I mostly use this to combine two tables together

*/

-- Gets jobs and companies from January
SELECT 
    job_title_short,
    company_id,
    job_location
FROM
    january_jobs

UNION ALL

-- Gets jobs and companies from February
SELECT 
    job_title_short,
    company_id,
    job_location
FROM
    february_jobs

UNION ALL

-- Gets jobs and companies from March
SELECT 
    job_title_short,
    company_id,
    job_location
FROM
    march_jobs;