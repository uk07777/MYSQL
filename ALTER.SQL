-- Write a SQL statement to rename the table countries to country_new.
ALTER TABLE countries 
RENAME TO country_name;

-- Write a SQL statement to add a column region_id to the table locations.
ALTER TABLE locations
ADD region_id INT;

-- Write a SQL statement to add a columns ID as the first column of the table locations.
ALTER TABLE locations
ADD ID INT FIRST;

-- Write a SQL statement to add a column region_id after state_province to the table locations.
ALTER TABLE locations
ADD region_id
AFTER state_province;

-- Write a SQL statement change the data type of the column country_id to integer in the table locations.
ALTER TABLE locations
MODIFY country_id INT;

-- Write a SQL statement to drop the column city from the table locations.
ALTER TABLE locations
DROP city;

-- Write a SQL statement to change the name of the column state_province to state, keeping the data type and size same.
-- Here is the structure of the table locations.

-- mysql> SHOW COLUMNS FROM locations;
-- +----------------+--------------+------+-----+---------+-------+
-- | Field          | Type         | Null | Key | Default | Extra |
-- +----------------+--------------+------+-----+---------+-------+
-- | LOCATION_ID    | decimal(4,0) | YES  |     | NULL    |       |
-- | STREET_ADDRESS | varchar(40)  | YES  |     | NULL    |       |
-- | POSTAL_CODE    | varchar(12)  | YES  |     | NULL    |       |
-- | CITY           | varchar(30)  | YES  |     | NULL    |       |
-- | STATE_PROVINCE | varchar(25)  | YES  |     | NULL    |       |
-- | COUNTRY_ID     | varchar(2)   | YES  |     | NULL    |       |
+----------------+--------------+------+-----+---------+-------+
ALTER TABLE locations
DROP state_province,
ADD state VARCHAR(25)
AFTER CITY;

-- In that case, if there are no data in the table, the old column will be removed and new column will be create, 
-- no problem at all, but if data in the table you can use the following statement :
ALTER TABLE locations
CHANGE state_province state varchar(25);

-- Write a MySQL statement to add a primary key for the columns location_id in the locations table.
ALTER TABLE locations
ADD PRIMARY KEY(location_id);

-- Write a MySQL statement to add a primary key for a combination of columns location_id and country_id.
ALTER TABLE locations
ADD PRIMARY KEY(location_id,country_id);

-- Write a SQL statement to drop the existing  key from the table locations 
-- on a combination of columns location_id and country_id
ALTER TABLE locations
DROP PRIMARY KEY;

--  Write a SQL statement to add a foreign key on job_id column of job_history
--  table referencing to the primary key job_id of jobs table
ALTER TABLE job_history
ADD FOREIGN KEY(job_id)
REFERENCES jobs(job_id);

-- Write a SQL statement to add a foreign key constraint named fk_job_id on job_id
-- column of job_history table referencing to the primary key job_id of jobs table.
ALTER TABLE job_history
ADD CONSTRAINT fk_job_id
FOREIGN KEY (job_id) REFERENCES jobs(job_id);

-- Write a SQL statement to drop the existing foreign key fk_job_id from job_history
-- table on job_id column which is referencing to the job_id of jobs table.
ALTER TABLE job_history
DROP FOREIGN KEY fk_job_id;

-- Write a MySQL statement to add an index named indx_job_id on job_id column in the table job_history.
ALTER TABLE job_history
ADD INDEX indx_job_id(job_id);

-- Write a SQL statement to drop the index indx_job_id from job_history table
ALTER TABLE job_history
DROP INDEX indx_job_id;