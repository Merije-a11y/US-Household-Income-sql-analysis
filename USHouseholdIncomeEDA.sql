SELECT * FROM us_household_project.ushouseholdincome;

SELECT * FROM us_household_project.ushouseholdincome_statistics;

-- Retrieve the total area of land and water by state
SELECT State_Name, SUM(ALand), SUM(AWater)
FROM us_household_project.ushouseholdincome
GROUP BY State_Name
ORDER BY 2 DESC;

-- Join matching data from both datasets
SELECT * 
FROM us_household_project.ushouseholdincome inc
INNER JOIN us_household_project.ushouseholdincome_statistics stat
ON inc.id = stat.id
WHERE Mean != 0;

-- Pull up the following columns: state_name, county, type, primary, meaan and median
SELECT inc.State_Name, County, Type, Mean, Median
FROM us_household_project.ushouseholdincome inc
INNER JOIN us_household_project.ushouseholdincome_statistics stat
ON inc.id = stat.id
WHERE Mean != 0;

-- Retrieve the average mean and median income by state
SELECT inc.State_Name, 
	ROUND(AVG(Mean), 2), 
	ROUND(AVG(Median), 2)
FROM us_household_project.ushouseholdincome inc
INNER JOIN us_household_project.ushouseholdincome_statistics stat
ON inc.id = stat.id
WHERE Mean != 0
GROUP BY inc.State_Name
ORDER BY 2 DESC;


-- Retrieve the average mean and median income by Type
SELECT Type, COUNT(Type),
	ROUND(AVG(Mean), 2), 
	ROUND(AVG(Median), 2)
FROM us_household_project.ushouseholdincome inc
INNER JOIN us_household_project.ushouseholdincome_statistics stat
ON inc.id = stat.id
WHERE Mean != 0
GROUP BY Type
HAVING  COUNT(Type) > 100
ORDER BY 3 DESC;

-- Retrieve the average income by City
SELECT inc.State_Name, City,
	ROUND(AVG(Mean), 2)
FROM us_household_project.ushouseholdincome inc
INNER JOIN us_household_project.ushouseholdincome_statistics stat
ON inc.id = stat.id
WHERE Mean != 0
GROUP BY  inc.State_Name, City
ORDER BY 3 DESC;