--  Write a MySQL query to create a simple table countries including columns country_id, country_name and region_id.
CREATE TABLE Countries(
    country_id INT,
    country_name VARCHAR(255),
    region_id INT
    );

-- Write a MySQL query to create a simple table countries including columns country_id,
--  country_name and region_id which is already exists.
CREATE TABLE IF NOT EXISTS Countries(
    country_id INT,
    country_name VARCHAR(255),
    region_id INT
);

-- Write a MySQL query to create the structure of a table dup_countries similar to countries
CREATE TABLE IF NOT EXISTS dup_countries
Like Countries;

-- Write a MySQL query to create a duplicate copy of countries table including structure and data by name dup_countries.
CREATE TABLE IF NOT EXISTS dup_countries AS SELECT * FROM countries;


-- copy both structure (including indexes) and data, the typical approach is:
CREATE TABLE dup_countries LIKE countries;  -- Copies structure including indexes
INSERT INTO dup_countries SELECT * FROM countries;  -- Copies data

-- Write a MySQL query to create a table countries set a constraint NOT NULL.
CREATE TABLE Countries(
    country_id INT NOT NULL,
    country_name VARCHAR(255) NOT NULL,
    region_id INT NOT NULL
);

--  Write a MySQL query to create a table named jobs including columns job_id, job_title,
--   min_salary, max_salary and check whether the max_salary amount exceeding the upper limit 25000.
CREATE TABLE Jobs(
    job_id INT,
    job_title VARCHAR(255),
    min_salary decimal(6,0),
    max_salary decimal(6,0),
    CONSTRAINT check_salary CHECK(max_salary<=25000)
);

-- Write a MySQL query to create a table named countries including columns country_id, 
-- country_name and region_id and make sure that no countries except Italy, India and China will be entered in the table.
CREATE TABLE countries(
    country_id INT,
    country_name VARCHAR(255),
    CONSTRAINT country_check CHECK(country_name IN('india','italy','china')),
    region_id INT
);

-- Write a MySQL query to create a table named job_histry including columns employee_id,
--  start_date, end_date, job_id and department_id and make sure that the value against
--   column end_date will be entered at the time of insertion to the format like '--/--/----'.
CREATE TABLE IF NOT EXISTS job_history(
    EMPLOYEE_ID decimal(6,0) NOT NULL,
    START_DATE date NOT NULL,
    END_DATE date NOT NULL
     -- CHECK constraint to ensure the end date format is '--/--/----'
    CHECK (END_DATE LIKE '--/--/----'),
    JOB_ID varchar(10) NOT NULL,
    DEPARTMENT_ID decimal(4,0) NOT NULL
);

-- Write a MySQL query to create a table named countries including columns country_id,
-- country_name and region_id and make sure that no duplicate data against column 
-- country_id will be allowed at the time of insertion.
CREATE TABLE Countries(
    country_id INT,
    country_name VARCHAR(255),
    region_id INT,
    UNIQUE(country_id)
);

-- Write a MySQL query to create a table named jobs including columns job_id, job_title, 
-- min_salary and max_salary, and make sure that, the default value for job_title is blank
-- and min_salary is 8000 and max_salary is NULL will be entered automatically at the time
-- of insertion if no value assigned for the specified columns.
CREATE TABLE  jobs(
    job_id decimal(5,0),
    job_title VARCHAR(255) DEFAULT ' ',
    min_salary decimal(5,0) DEFAULT 8000,
    max_salary decimal(5,0) DEFAULT NULL
);

-- Write a MySQL query to create a table named countries including columns country_id,
-- country_name and region_id and make sure that the country_id column will be a key field 
-- which will not contain any duplicate data at the time of insertion.
CREATE TABLE Countries(
    country_id decimal(5,0) PRIMARY KEY,
    country_name VARCHAR(255),
    region_id decimal(5,0)
);

-- Write a MySQL query to create a table countries including columns country_id, country_name and
-- region_id and make sure that the column country_id will be unique and store an auto incremented value.
CREATE TABLE Countries(
    country_id INT AUTO_INCREMENT PRIMARY KEY,
    country_name VARCHAR(255),
    region_id decimal(5,0)
);

-- Write a MySQL query to create a table countries including columns country_id, 
-- country_name and region_id and make sure that the combination of columns country_id 
-- and region_id will be unique.
CREATE TABLE Countries(
    country_id decimal(5,0),
    country_name VARCHAR(255),
    region_id decimal(5,0),
    PRIMARY KEY(country_id,region_id)
);

-- Write a MySQL query to create a table named job_history with columns employee_id, 
-- start_date, end_date, job_id, and department_id. Ensure that:
-- employee_id cannot have duplicate values (i.e., it must be unique).
-- job_id is a foreign key that references the jobs table.
CREATE TABLE job_history (
    employee_id DECIMAL(5,0) PRIMARY KEY,
    start_date DATE,
    end_date DATE,
    job_id VARCHAR(10),  
    department_id DECIMAL(5,0),
    FOREIGN KEY (job_id) REFERENCES jobs(job_id)
);

--  Write a MySQL query to create a table employees including columns employee_id, first_name, last_name,
--  email, phone_number hire_date, job_id, salary, commission, manager_id and department_id and 
--  make sure that, the employee_id column does not contain any duplicate value at the time of 
--  insertion and the foreign key columns combined by department_id and manager_id columns contain
--   only those unique combination values, which combinations are exists in the departments table.

-- Assume the structure of departments table below.

-- +-----------------+--------------+------+-----+---------+-------+
-- | Field           | Type         | Null | Key | Default | Extra |
-- +-----------------+--------------+------+-----+---------+-------+
-- | DEPARTMENT_ID   | decimal(4,0) | NO   | PRI | 0       |       |
-- | DEPARTMENT_NAME | varchar(30)  | NO   |     | NULL    |       |
-- | MANAGER_ID      | decimal(6,0) | NO   | PRI | 0       |       |
-- | LOCATION_ID     | decimal(4,0) | YES  |     | NULL    |       |
-- +-----------------+--------------+------+-----+---------+-------+
CREATE TABLE IF NOT EXISTS employees(
    EMPLOYEE_ID DECIMAL(6,0) NOT NULL PRIMARY KEY,
    FIRST_NAME VARCHAR(20) DEFAULT NULL,
    LAST_NAME VARCHAR(25) NOT NULL,
    EMAIL VARCHAR(25) NOT NULL,
    PHONE_NUMBER VARCHAR(20) DEFAULT NULL,
    HIRE_DATE DATE NOT NULL,
    JOB_ID VARCHAR(10) NOT NULL,
    SALARY DECIMAL(8,2) DEFAULT NULL,
    COMMISSION_PCT DECIMAL(2,2) DEFAULT NULL,
    MANAGER_ID DECIMAL(6,0) DEFAULT NULL,
    DEPARTMENT_ID DECIMAL(4,0) DEFAULT NULL,
    FOREIGN KEY(DEPARTMENT_ID, MANAGER_ID) REFERENCES departments(DEPARTMENT_ID, MANAGER_ID)
);

