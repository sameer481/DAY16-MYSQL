-- ============================================================================
-- Day 16: MySQL String Functions - Practical Queries
-- ============================================================================

CREATE DATABASE IF NOT EXISTS day16_string_functions;
USE day16_string_functions;

DROP TABLE IF EXISTS employees;
CREATE TABLE employees (
    emp_id INT PRIMARY KEY AUTO_INCREMENT,
    first_name VARCHAR(50),
    last_name VARCHAR(50),
    email VARCHAR(100),
    department VARCHAR(50),
    phone VARCHAR(20)
);

INSERT INTO employees (first_name, last_name, email, department, phone) VALUES
('  alice ', 'johnson', 'ALICE.JOHNSON@COMPANY.COM', 'Engineering', '9876543210'),
('bob', 'SMITH', 'bob.smith@company.com', 'Marketing', '1234567890'),
('Charlie', NULL, 'charlie@company.com', 'Sales', '5551234567'),
('diana', 'prince', 'diana.prince@corp.org', 'Engineering', '9998887776');

-- ----------------------------------------------------------------------------
-- 1. Case Conversion: UPPER(), LOWER()
-- ----------------------------------------------------------------------------
SELECT
    emp_id,
    UPPER(first_name) AS upper_first,
    LOWER(email) AS normalized_email
FROM employees;

-- ----------------------------------------------------------------------------
-- 2. Trimming Whitespace: TRIM(), LTRIM(), RTRIM()
-- ----------------------------------------------------------------------------
SELECT
    emp_id,
    first_name AS raw_name,
    TRIM(first_name) AS clean_name,
    TRIM(BOTH '0' FROM '0004200') AS trimmed_zeros
FROM employees;

-- ----------------------------------------------------------------------------
-- 3. Concatenation: CONCAT() vs CONCAT_WS()
-- ----------------------------------------------------------------------------
-- CONCAT returns NULL if any argument is NULL (see Charlie)
SELECT
    emp_id,
    CONCAT(TRIM(first_name), ' ', last_name) AS full_name_concat,
    CONCAT_WS(' ', TRIM(first_name), last_name) AS full_name_ws
FROM employees;

-- ----------------------------------------------------------------------------
-- 4. Length Functions: LENGTH() vs CHAR_LENGTH()
-- ----------------------------------------------------------------------------
SELECT
    'Café' AS sample_text,
    CHAR_LENGTH('Café') AS char_count,
    LENGTH('Café') AS byte_count;

SELECT
    emp_id,
    TRIM(first_name) AS name,
    CHAR_LENGTH(TRIM(first_name)) AS name_length
FROM employees;

-- ----------------------------------------------------------------------------
-- 5. Substring & Slicing: SUBSTRING(), LEFT(), RIGHT(), SUBSTRING_INDEX()
-- ----------------------------------------------------------------------------
SELECT
    emp_id,
    email,
    LEFT(email, 5) AS first_5_chars,
    RIGHT(phone, 4) AS last_4_digits,
    SUBSTRING(phone, 1, 3) AS area_code,
    SUBSTRING_INDEX(email, '@', 1) AS username,
    SUBSTRING_INDEX(email, '@', -1) AS domain
FROM employees;

-- ----------------------------------------------------------------------------
-- 6. Padding: LPAD(), RPAD()
-- ----------------------------------------------------------------------------
SELECT
    emp_id,
    LPAD(emp_id, 4, '0') AS formatted_id,
    RPAD(TRIM(first_name), 10, '.') AS padded_name
FROM employees;

-- ----------------------------------------------------------------------------
-- 7. Searching & Replacing: LOCATE(), INSTR(), REPLACE(), REVERSE()
-- ----------------------------------------------------------------------------
SELECT
    emp_id,
    email,
    LOCATE('@', email) AS at_position,
    INSTR(email, 'company') AS company_pos,
    REPLACE(LOWER(email), 'company.com', 'newcorp.com') AS updated_email,
    REVERSE(TRIM(first_name)) AS reversed_name
FROM employees;

-- ----------------------------------------------------------------------------
-- 8. Real-World Example: Format Full Name & Mask Phone Number
-- ----------------------------------------------------------------------------
SELECT
    emp_id,
    CONCAT_WS(' ',
        CONCAT(UPPER(LEFT(TRIM(first_name), 1)), LOWER(SUBSTRING(TRIM(first_name), 2))),
        CONCAT(UPPER(LEFT(last_name, 1)), LOWER(SUBSTRING(last_name, 2)))
    ) AS proper_case_name,
    CONCAT('******', RIGHT(phone, 4)) AS masked_phone
FROM employees;
