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