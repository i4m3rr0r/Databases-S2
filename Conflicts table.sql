CREATE DATABASE ConflictData2025;
USE ConflictData2025;

CREATE TABLE staging_conflicts (
    active_year VARCHAR(50),
    conflict_name VARCHAR(255),
    side_a VARCHAR(255),
    side_b VARCHAR(255),
    where_coordinates VARCHAR(255),
    adm_1 VARCHAR(255),
    country VARCHAR(255),
    region VARCHAR(100),
    date_start DATE,
    date_end DATE,
    deaths_a INT,
    deaths_b INT,
    deaths_civ INT,
    high_est INT,
    low_est INT
);

LOAD DATA LOCAL INFILE 'C:/Users/Gabriel Williams/OneDrive - Bath Spa University/Desktop/Databses S2/GEDEvent_v25_01_25_12.csv' 
INTO TABLE staging_conflicts 
CHARACTER SET latin1            -- This handles those tricky accented characters
FIELDS TERMINATED BY ',' 
OPTIONALLY ENCLOSED BY '"' 
LINES TERMINATED BY '\r\n' 
IGNORE 1 ROWS;

SELECT COUNT(*) FROM staging_conflicts 