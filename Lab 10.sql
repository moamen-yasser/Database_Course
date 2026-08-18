USE MET;

CREATE TABLE Customers(
	custNo INTEGER PRIMARY KEY NOT NULL,
	fName VARCHAR(50) NOT NULL,
	lName VARCHAR(50) NOT NULL
);

ALTER TABLE Customers 
ADD Email varchar(100);

ALTER TABLE Customers
ALTER COLUMN Email VARCHAR(50) NOT NULL;

ALTER TABLE Customers
DROP COLUMN Email;

SELECT * FROM Customers;

/*
Example 8.6 
Create a view so that the manager at branch B03 can see only the details of staff who work in his or her branch office.
*/

CREATE VIEW Manager3Staff
AS 
SELECT * 
FROM Staff
WHERE branchNo = 'B03';

SELECT * FROM Manager3Staff;

/*
Example 6.7 
Create a view of the staff details at branch B03 that excludes salary information, 
so that only managers can access the salary details for staff who work at their branch.
*/

CREATE VIEW ExcludeSalaray
AS
SELECT staffNo, fName, lName, city, position, branchNo
FROM Staff
WHERE branchNo = 'B03';

DROP VIEW ExcludeSalaray;

CREATE VIEW ExcludeSalaray
AS
SELECT staffNo, fName, lName, city, position, branchNo
FROM Manager3Staff;

SELECT * FROM ExcludeSalaray;