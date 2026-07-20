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
('s2', 'Samy', 'Tamer', 'Cairo', 'Assistant', 30000, 'B02'),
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