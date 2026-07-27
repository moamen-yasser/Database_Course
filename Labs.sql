CREATE DATABASE MET;
USE MET;

CREATE TABLE Staff(
	staffNo varchar(10) primary key not null,
	fName varchar(50) not null,
	lName varchar(50),
	city varchar(100),
	position varchar(50) not null,
	salary int not null,
	branchNo varchar(10)
);

INSERT INTO Staff VALUES
('s1', 'Gad', 'Ahemd', 'Tanta', 'Manager', 60000, 'B02'),
('s2', 'Samy', 'Tamer', 'Cairo', 'Assistant', 30000, null),
('s3', 'Samy', 'Ahemd', 'Tanta', 'Supervisor', 50000, 'B01'),
('s4', 'Tamer', 'Samir', 'Giza', 'Manager', 40000, 'B03');

/*
Example 7.1 Retrieve all columns, all rows.
List full details of all staff.     
*/

SELECT staffNo, fName, lName, city, position, salary, branchNo
FROM Staff;

SELECT * FROM Staff;

/*
Example 7.2 Retrieve specific columns, all rows.
Produce a list of salaries for all staff, showing only the staff number, the first and last names, and the salary details.
*/

SELECT staffNo, fName, lName, salary
FROM Staff;

/*
Example 7.3 Use of DISTINCT
List all cities of staff.
*/

SELECT DISTINCT city
FROM Staff;

/*
Example 7.4 Calculated fields
Produce a list of monthly salaries for all staff, showing the staff number, the first and last names, and the salary details.
*/

SELECT staffNo, fName, lName, salary/12 As monthlySalary
FROM Staff;

/*
Example 7.5 Comparison search condition
List all staff with a salary greater than £30,000.
*/

SELECT * FROM Staff
WHERE salary > 30000;

/*
Example 7.6 Compound comparison search condition
List the staff residing in Cairo or Giza.
*/

SELECT * FROM Staff
WHERE city = 'Cairo' OR city = 'Giza';

/*
Example 7.7 Range search condition (BETWEEN / NOT BETWEEN)
List all staff with a salary between £30,000 and £50,000.
*/

SELECT * FROM Staff
WHERE salary >= 30000 AND salary <= 50000;

SELECT * FROM Staff
WHERE salary between 30000 AND 50000;

/*
Example 7.8 Set membership search condition (IN/NOT IN)
List of all managers and supervisors
*/

SELECT * FROM Staff
WHERE position = 'Manager' OR position = 'Supervisor';

SELECT * FROM Staff
WHERE position IN ('Manager', 'Supervisor');

/*
Example 7.9 Pattern match search condition (LIKE/NOT LIKE)
Find all the staff whose names begin with the letter "G" or "T".
*/

SELECT * FROM Staff 
WHERE fName LIKE 'G%' OR fName LIKE 'T%';


/*
Example 7.10 NULL search condition (IS NULL/IS NOT NULL)
List the details of all staff where a branch number has not been supplied.
*/

SELECT * FROM Staff
WHERE branchNo is null;

/*
Example 7.11 Single-column ordering
Produce a list of salaries for all staff, arranged in descending order of salary.
*/

SELECT * FROM Staff
ORDER BY salary DESC;

/*
Example 7.12 Multiple column ordering
Produce a list of all staff sorted descending by the " lName " 
*/

SELECT * FROM Staff
ORDER BY lName DESC;

SELECT * FROM Staff
ORDER BY lName DESC, salary;