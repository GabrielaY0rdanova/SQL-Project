/* Handling Dates

Date Functions in SQL: Used to perform operations on date and time values
    - ::DATE : Converts to a date format by removing the time portion
    - AT TIME ZONE: Convertis a timestamp to a specified time zone
    - EXTRACT : Gets specific date parts (e.g., year, month, day)

job_posted_date
The timestamp YYYY-MM-DD HH:MM:SS of when a job was posted in UTC
    - This column will be our focus during this section

*/

SELECT job_posted_date
FROM job_postings_fact
LIMIT 10;


/* ::DATE

    SELECT
        timestamp_column::DATE AS date_column
    FROM
        table_name;

Notes:
    :: - used for casting, which means converting a value from one data type to another
        You can use it to convert a host of different data types


            SELECT 
                '2023-02-19'::DATE,
                '123'::INTEGER,
                'true'::BOOLEAN,
                '3.14'::REAL;

    ::DATE - convert this value into a date format
        In this case, it's converting a timestamp into a date format
        Date Format: YYYY-MM-DD
        Timestamp Format: YYYY-MM-DD HH:MM:SS

*/

 SELECT 
    '2023-02-19'::DATE,
    '123'::INTEGER,
    'true'::BOOLEAN,
    '3.14'::REAL;


SELECT
    job_title_short AS title,
    job_location AS location,
    job_posted_date::DATE AS date
FROM
    job_postings_fact;


/* AT TIME ZONE
Notes:
    - AT TIME ZONE - converts timestamps between different time zones
    - It can be used on timestamps with or without time zone information
    - Recal:
        TIMESTAMP
            A specific date and time without timezone: 2024-02-06 15:04:05
            Format: YYYY-MM-DD HH:MM:SS
        TIMESTAMP WITH TIME ZONE
            A specific date and time with timezone information : 2024-02-06 15:04:05+00:00
            Similar to TIMESTAMP, but includes time zone information

*/

/* Timestamps with Time Zone:
    - Stored as UTC, displayed per query's or system's time zone
    - AT TIME ZONE converts UTC to the specified time zone correctly

        SELECT
            column_name AT TIME ZONE 'EST'
        FROM 
            table_name;

*/

/* Timestamps without Time Zone (our situation):
    - Treated as local time in PostgreSQL
    - Using AT TIME ZONE assumes the machine's time zone for conversion; specify it, pr the default is UTC

        SELECT
            column_name AT TIME ZONE 'UTC' AT TIME ZONE 'EST'
        FROM 
            table_name;

*/

SELECT
    job_title_short AS title,
    job_location AS location,
    job_posted_date AT TIME ZONE 'UTC' AT TIME ZONE 'EST' AS date_time
FROM
    job_postings_fact
LIMIT 5;

/* EXTRACT
Notes:
    - EXTRACT - gets field (e.g., year, month, day) from a date/time value

        SELECT
            EXTRACT(MONTH FROM column_name) AS column_month
        FROM table_name

*/

SELECT
    job_title_short AS title,
    job_location AS location,
    job_posted_date AT TIME ZONE 'UTC' AT TIME ZONE 'EST' AS date_time,
    EXTRACT(MONTH FROM job_posted_date) AS date_month,
    EXTRACT(YEAR FROM job_posted_date) AS date_year
FROM
    job_postings_fact
LIMIT 5;


SELECT
    COUNT(job_id) AS job_posted_count,
    EXTRACT(MONTH FROM job_posted_date) AS month
FROM
    job_postings_fact
WHERE job_title_short = 'Data Analyst'
GROUP BY
    month
ORDER BY job_posted_count DESC;
