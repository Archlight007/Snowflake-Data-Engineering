---------------- NUMERIC DATATYPES ----------------
CREATE TABLE NUMERIC_TEST(
    EMP_ID NUMBER(10,0),
    SALARY NUMBER(10,2),
    BONUS FLOAT
);


---------------- STRING DATATYPES ----------------
CREATE TABLE STRING_TEST(
    EMP_NAME VARCHAR(100),
    DEPARTMENT STRING,
    GRADE CHAR(1)
);


---------------- DATE AND TIME DATATYPES ----------------
SELECT CURRENT_DATE();          -- OUTPUT => 2026-12-26
SELECT CURRENT_TIME();          -- OUTPUT => 09:41:07
SELECT CURRENT_TIMESTAMP();     -- OUTPUT => 2026-12-26 09:41:15.076 -0800


---------------- DATE FUNCTIONS ----------------
SELECT DATEADD(DAY, 10, CURRENT_DATE());    -- OUTPUT => 2027-01-05

SELECT DATEDIFF(
    DAY,
    '2025-01-01',
    '2025-12-31'
);                                          -- OUTPUT => 364

SELECT YEAR(CURRENT_DATE());                -- OUTPUT => 2026

SELECT MONTH(CURRENT_DATE());               -- OUTPUT => 12


---------------- BOOLEAN DATATYPE ----------------
CREATE TABLE STATUS_TEST(
    ID INT,
    IS_ACTIVE BOOLEAN
);

INSERT INTO STATUS_TEST VALUES
(1, TRUE),
(2, FALSE);


---------------- SEMI-STRUCTURED DATATYPES (Very-Imp) ----------------
/*
Data type	     Purpose
VARIANT	         Flexible semi-structured values
OBJECT	         Key-value pairs
ARRAY	         Collection of values
*/
CREATE TABLE CUSTOMER_JSON(
    CUSTOMER_ID INT,
    DETAILS VARIANT
);

INSERT INTO CUSTOMER_JSON
SELECT 101, PARSE_JSON(
    '{"Name":"Amit", "City":"Noida", "Age": 32}'
);

SELECT
    CUSTOMER_ID,
    DETAILS:Name::STRING AS NAME,
    DETAILS:CITY::STRING AS CITY,
    DETAILS:Age::INT AS AGE
FROM CUSTOMER_JSON;

-- This is particularly useful when ingesting API responses and JSON files.


---------------- CLUSTERING KEYS ----------------
CREATE TABLE SALES (
    SALES_ID INT,
    CUSTOMER_ID INT,
    SALES_DATE DATE,
    AMOUNT NUMBER(12,2)
)
CLUSTER BY (SALES_DATE);

ALTER TABLE SALES
CLUSTER BY (SALES_DATE);