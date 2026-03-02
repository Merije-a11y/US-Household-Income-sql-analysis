SELECT * FROM us_household_project.ushouseholdincome;

SELECT * FROM us_household_project.ushouseholdincome_statistics;

ALTER TABLE 
us_household_project.ushouseholdincome_statistics
RENAME COLUMN `ï»¿id` TO id
;

SELECT * 
FROM us_household_project.ushouseholdincome_statistics;

SELECT COUNT(id)
FROM us_household_project.ushouseholdincome;

SELECT COUNT(id)
FROM us_household_project.ushouseholdincome_statistics;

-- Check for duplicates
SELECT id, COUNT(*) AS Duplicates
FROM us_household_project.ushouseholdincome
GROUP BY id
HAVING COUNT(*) > 1 ;

-- Verifying duplicates
SELECT *
FROM us_household_project.ushouseholdincome
WHERE id IN(
	SELECT id
    FROM(
		SELECT id, COUNT(*) AS Duplicates
		FROM us_household_project.ushouseholdincome
		GROUP BY id
		HAVING COUNT(*) > 1 
        )AS dup
        )
ORDER BY id;

SELECT *
FROM (
SELECT row_id, 
id,
ROW_NUMBER() OVER(PARTITION BY id ORDER BY id) AS row_num
FROM us_household_project.ushouseholdincome
) duplicates
WHERE row_num > 1
;


-- Removing Duplicates
DELETE FROM ushouseholdincome
WHERE row_id IN (
SELECT row_id
FROM (
SELECT row_id, 
id,
ROW_NUMBER() OVER(PARTITION BY id ORDER BY id) AS row_num
FROM us_household_project.ushouseholdincome
) duplicates
WHERE row_num > 1)
;

SELECT *
FROM us_household_project.ushouseholdincome;

-- Check for duplicates (statistic)
SELECT id, COUNT(*) AS Duplicates
FROM us_household_project.ushouseholdincome_statistics
GROUP BY id
HAVING COUNT(*) > 1;

-- Check for standization
SELECT DISTINCT State_Name
FROM us_household_project.ushouseholdincome
;

UPDATE us_household_project.ushouseholdincome
SET State_Name = 'Georgia'
WHERE State_Name = 'georia'
;

UPDATE us_household_project.ushouseholdincome
SET State_Name = 'Alabama'
WHERE State_Name = 'alabama'
;
-- Check for blanks
SELECT *
FROM us_household_project.ushouseholdincome
WHERE Place = ''
;

SELECT *
FROM us_household_project.ushouseholdincome
WHERE County = 'Autauga County'
AND City = 'Vinemont'
;

UPDATE us_household_project.ushouseholdincome
SET Place = 'Autaugaville'
WHERE County = 'Autauga County'
AND City = 'Vinemont'
;

SELECT Type, COUNT(Type)
FROM us_household_project.ushouseholdincome
GROUP BY Type
;

UPDATE us_household_project.ushouseholdincome
SET Type = 'Borough'
WHERE Type = 'Boroughs'
;