SELECT * FROM Staff;

/*
Example 7.13 Use of COUNT(*)
Find the number of staff with salaries greater than 40,000.
*/

SELECT COUNT(*) AS myCount
FROM Staff
WHERE salary > 40000;

SELECT COUNT(*) AS myCount
FROM Staff
WHERE salary > 40000;


/*
Example 7.14 Use of COUNT (DISTINCT/ALL)
How many different positions are there in the Staff table?
*/

SELECT COUNT(position) AS myCount
FROM Staff;

SELECT COUNT(ALL position) AS myCount
FROM Staff;

SELECT COUNT(DISTINCT position) AS myCount
FROM Staff;

/*
Example 7.15 Use of COUNT and SUM
Find the total number of Managers and the sum of their salaries.
*/

SELECT COUNT(position) AS managerCounts, SUM(salary) AS totalSalaries 
FROM Staff
WHERE position = 'Manager';

/*
Example 7.16 Use of MIN, MAX, AVG
Find the minimum, maximum and average staff salary.
*/

SELECT MIN(salary) AS myMin, MAX(salary) AS myMax, AVG(salary) AS myAvg
FROM Staff;

/*
Example 7.17 Use of GROUP BY
Find the number of staff working in each branch and the sum of their salaries.
*/

SELECT branchNo, COUNT(staffNo) AS myCount, SUM(salary) AS mySum
FROM Staff
GROUP BY branchNo
ORDER BY branchNo;

/*
Example 7.18 Use of HAVING
For each branch office with more than one member of staff, find the number of staff working in each branch and the sum of their salaries.
*/

SELECT branchNo, COUNT(staffNo) AS myCount, SUM(salary) AS mySum
FROM Staff
WHERE salary >= 20000
GROUP BY branchNo
HAVING COUNT(staffNo) > 1
ORDER BY branchNo;