CREATE DATABASE SPARK;
USE SPARK;

CREATE TABLE Branch (
    branchNo VARCHAR(10) PRIMARY KEY NOT NULL,
    city VARCHAR(50) NOT NULL,
    telephone VARCHAR(20)
);

CREATE TABLE Staff (
    staffNo VARCHAR(10) PRIMARY KEY NOT NULL,
    fName VARCHAR(50) NOT NULL,
    lName VARCHAR(50) NOT NULL,
    city VARCHAR(50),
    position VARCHAR(50),
    salary INT,
    branchNo VARCHAR(10),
    FOREIGN KEY (branchNo) REFERENCES Branch(branchNo)
);

CREATE TABLE Project (
    projNo VARCHAR(10) PRIMARY KEY NOT NULL,
    city VARCHAR(50),
    postcode VARCHAR(20),
    staffNo VARCHAR(10),
    FOREIGN KEY (staffNo) REFERENCES Staff(staffNo)
);

INSERT INTO Branch (branchNo, city, telephone) VALUES
('B01', 'Banha', '2234'),
('B02', 'Cairo', '2456'),
('B03', 'Mansoura', '3467');

INSERT INTO Staff (staffNo, fName, lName, city, position, salary, branchNo) VALUES
('s1', 'Gad', 'Ahmed', 'Tanta', 'Manager', 60000, 'B02'),
('s2', 'Samy', 'Tamer', 'Cairo', 'Assistant', 30000, 'B02'),
('s3', 'Samy', 'Ahmed', 'Tanta', 'Supervisor', 50000, 'B01'),
('s4', 'Tamer', 'Samir', 'Giza', 'Manager', 40000, 'B03');

INSERT INTO Project (projNo, city, postcode, staffNo) VALUES
('PT11', 'Zakazik', '2234', 's3'),
('PT21', 'Demiat', '2456', 's1'),
('PT32', 'Tanta', '3467', 's2');


/*
Example 7.19 Using a subquery with equality
List the staff at the branch located in Cairo.
*/

SELECT * FROM Staff
WHERE branchNo = (SELECT branchNo 
                  FROM Branch 
                  WHERE city = 'Cairo');

/*
Example 7.20 Using a subquery with an aggregate function
List all staff whose salary is greater than the average salary and show by how much their salary is greater than the average.
*/

SELECT staffNo, fName, lName, 
(salary - (SELECT AVG(salary) FROM Staff)) AS diffSalary 
FROM Staff
WHERE salary > (SELECT AVG(salary) FROM Staff);


/*
Example 7.21 Nested subqueries: use of IN
List the projects that are handled by staff who work in the branch located in Cairo
*/

SELECT * FROM Project WHERE staffNo IN 
(SELECT staffNo FROM Staff WHERE branchNo = 
(SELECT branchNo FROM Branch WHERE city = 'Cairo'));

/*
Example 7.22 Use of ANY/SOME
Find all staff whose salary is larger than the salary of at least one member of staff at branch B02.
*/

SELECT * FROM Staff 
WHERE salary > SOME (SELECT salary FROM Staff WHERE branchNo = 'B02');

/*
Example 7.23 Use of ALL
Find all staff with salaries larger than the salary of every member of staff whose first name is Samy.
*/

SELECT * FROM Staff 
WHERE salary > ALL (SELECT salary FROM Staff WHERE fName = 'Samy');


/*
Example 7.24 Simple join:
Produce a list of all staff and the projects for which they work.
*/

SELECT s.staffNo, fName, lName, projNo, p.city
FROM Staff s, Project p
WHERE s.staffNo = p.staffNo;

SELECT s.staffNo, fName, lName, projNo, p.city
FROM Staff s JOIN Project p
ON s.staffNo = p.staffNo;

/*
Example 7.25 Sorting a join
Produce a list of all staff and the projects for which they work, arranged in order of project number and the staff number.
*/

SELECT s.staffNo, fName, lName, projNo, p.city
FROM Staff s, Project p
WHERE s.staffNo = p.staffNo
ORDER BY projNo , s.staffNo;

/*
Example 7.26 Three-table join
For each branch, list the numbers and names of staff who work in projects, 
including the city in which the branch is located and the project number that the staff manages.
*/

SELECT b.branchNo, b.city, s.staffNo, fName, lName, projNo, postcode
FROM Branch b , Staff s, Project p
WHERE b.branchNo = s.branchNo AND s.staffNo = p.staffNo
ORDER BY b.branchNo, s.staffNo, projNo;