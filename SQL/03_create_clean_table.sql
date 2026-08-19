/*
Canadian Labour Market Analytics
03 - Create the decoded and analysis-ready CLEAN table
*/

USE ROLE ACCOUNTADMIN;
USE WAREHOUSE COMPUTE_WH;
USE DATABASE CANADIAN_LABOUR_MARKET;

CREATE OR REPLACE TABLE CLEAN.LABOUR_FORCE_SURVEY_JULY_2026 AS
SELECT
    R.*,

    DATE_FROM_PARTS(SURVYEAR, SURVMNTH, 1) AS SURVEY_MONTH,

    CASE PROV
        WHEN 10 THEN 'Newfoundland and Labrador'
        WHEN 11 THEN 'Prince Edward Island'
        WHEN 12 THEN 'Nova Scotia'
        WHEN 13 THEN 'New Brunswick'
        WHEN 24 THEN 'Quebec'
        WHEN 35 THEN 'Ontario'
        WHEN 46 THEN 'Manitoba'
        WHEN 47 THEN 'Saskatchewan'
        WHEN 48 THEN 'Alberta'
        WHEN 59 THEN 'British Columbia'
        ELSE 'Unknown'
    END AS PROVINCE_NAME,

    CASE GENDER
        WHEN 1 THEN 'Male'
        WHEN 2 THEN 'Female'
        ELSE 'Unknown'
    END AS GENDER_LABEL,

    CASE AGE_12
        WHEN 1  THEN '15 to 19'
        WHEN 2  THEN '20 to 24'
        WHEN 3  THEN '25 to 29'
        WHEN 4  THEN '30 to 34'
        WHEN 5  THEN '35 to 39'
        WHEN 6  THEN '40 to 44'
        WHEN 7  THEN '45 to 49'
        WHEN 8  THEN '50 to 54'
        WHEN 9  THEN '55 to 59'
        WHEN 10 THEN '60 to 64'
        WHEN 11 THEN '65 to 69'
        WHEN 12 THEN '70 and over'
        ELSE 'Unknown'
    END AS AGE_GROUP,

    CASE EDUC
        WHEN 0 THEN '0 to 8 years'
        WHEN 1 THEN 'Some high school'
        WHEN 2 THEN 'High school graduate'
        WHEN 3 THEN 'Some post-secondary'
        WHEN 4 THEN 'Post-secondary certificate or diploma'
        WHEN 5 THEN 'Bachelor''s degree'
        WHEN 6 THEN 'Above bachelor''s degree'
        ELSE 'Unknown'
    END AS EDUCATION_LEVEL,

    CASE LFSSTAT
        WHEN 1 THEN 'Employed, at work'
        WHEN 2 THEN 'Employed, absent from work'
        WHEN 3 THEN 'Unemployed'
        WHEN 4 THEN 'Not in labour force'
        ELSE 'Unknown'
    END AS LABOUR_FORCE_STATUS,

    CASE NAICS_21
        WHEN 1  THEN 'Agriculture'
        WHEN 2  THEN 'Forestry and logging'
        WHEN 3  THEN 'Fishing, hunting and trapping'
        WHEN 4  THEN 'Mining, quarrying, and oil and gas extraction'
        WHEN 5  THEN 'Utilities'
        WHEN 6  THEN 'Construction'
        WHEN 7  THEN 'Durable-goods manufacturing'
        WHEN 8  THEN 'Non-durable-goods manufacturing'
        WHEN 9  THEN 'Wholesale trade'
        WHEN 10 THEN 'Retail trade'
        WHEN 11 THEN 'Transportation and warehousing'
        WHEN 12 THEN 'Finance and insurance'
        WHEN 13 THEN 'Real estate, rental and leasing'
        WHEN 14 THEN 'Professional, scientific and technical services'
        WHEN 15 THEN 'Business, building and support services'
        WHEN 16 THEN 'Educational services'
        WHEN 17 THEN 'Health care and social assistance'
        WHEN 18 THEN 'Information, culture and recreation'
        WHEN 19 THEN 'Accommodation and food services'
        WHEN 20 THEN 'Other services'
        WHEN 21 THEN 'Public administration'
        ELSE 'Unknown'
    END AS INDUSTRY_NAME,

    HRLYEARN / 100.0 AS HOURLY_EARNINGS

FROM RAW.LABOUR_FORCE_SURVEY_JULY_2026 AS R;

-- Validate the clean table and decoded categories.
SELECT
    COUNT(*) AS TOTAL_CLEAN_ROWS,
    COUNT_IF(PROVINCE_NAME = 'Unknown')       AS UNKNOWN_PROVINCES,
    COUNT_IF(GENDER_LABEL = 'Unknown')        AS UNKNOWN_GENDERS,
    COUNT_IF(AGE_GROUP = 'Unknown')           AS UNKNOWN_AGE_GROUPS,
    COUNT_IF(EDUCATION_LEVEL = 'Unknown')     AS UNKNOWN_EDUCATION_LEVELS,
    COUNT_IF(LABOUR_FORCE_STATUS = 'Unknown') AS UNKNOWN_LABOUR_STATUSES
FROM CLEAN.LABOUR_FORCE_SURVEY_JULY_2026;

-- Expected result: 113,603 rows and 0 unknowns for the five core dimensions.

