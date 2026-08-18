CREATE DATABASE BRANCH_PROJECT;
USE BRANCH_PROJECT;

CREATE TABLE Branch(
	branchNo varchar(10) PRIMARY KEY NOT NULL,
	city varchar(50),
);

CREATE TABLE Project(
	projectNo varchar(10) PRIMARY KEY NOT NULL,
	city varchar(50),
);

INSERT INTO Branch VALUES
('B01', 'Banha'),
('B02', 'Cairo'),
('B03', 'Mansoura');

INSERT INTO Project VALUES
('PT11', 'Zakazik'),
('PT21', 'Cairo'),
('PT31', 'Mansoura');

/*
Example 7.27
The (Inner) join of these two tables
*/

SELECT b.*, p.* 
FROM Branch b, Project p 
WHERE b.city = p.city;

SELECT b.*, p.* 
FROM Branch b
JOIN Project p 
ON b.city = p.city;

SELECT b.*, p.* 
FROM Branch b
INNER JOIN Project p 
ON b.city = p.city;

/*
Example 7.28 Left Outer join
List all branch offices and any projects that are in the same city.
The Left Outer join of these two tables
*/

SELECT b.*, p.* 
FROM Branch b
LEFT JOIN Project p 
ON b.city = p.city;

/*
Example 7.29 Right Outer join
List all projects and any branch offices that are in the same city.
The Right Outer join of these two tables:
*/

SELECT b.*, p.* 
FROM Branch b
Right JOIN Project p 
ON b.city = p.city;

/*
Example 7.30 Full Outer join
List the branch offices and projects that are in the same city along with any unmatched branches or projects.
The Full Outer join of these two tables:
*/

SELECT b.*, p.* 
FROM Branch b
FULL JOIN Project p 
ON b.city = p.city;

/*
Example 7.32 Use of UNION
Construct a list of all cities where there is either a branch office or a project.
*/

(SELECT city FROM Branch WHERE city IS NOT NULL)
UNION
(SELECT city FROM Project WHERE city IS NOT NULL)


/*
Example 7.33 Use of INTERSECT
Construct a list of all cities where there is both a branch office and a property.
*/

(SELECT city FROM Branch WHERE city IS NOT NULL)
INTERSECT
(SELECT city FROM Project WHERE city IS NOT NULL)

SELECT b.city
FROM Branch b, Project p 
WHERE b.city = p.city;

/*
Example 7.34 Use of EXCEPT
Construct a list of all cities where there is a branch office but no properties.
*/

(SELECT city FROM Branch WHERE city IS NOT NULL)
EXCEPT
(SELECT city FROM Project WHERE city IS NOT NULL)

SELECT DISTINCT city
FROM Branch 
WHERE city NOT IN (SELECT city FROM Project WHERE city IS NOT NULL);