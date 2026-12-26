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