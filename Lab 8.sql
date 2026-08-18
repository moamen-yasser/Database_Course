USE SPARK; 

/*
Example 7.35 INSERT . . . VALUES
Insert a new row into the Staff table supplying data for all columns.
*/

INSERT INTO Staff (staffNo,fName, lName, city, position, salary, branchNo)
VALUES ('S5', 'Moamen', 'Yasser', 'Gharbia', 'CEO', 100000, 'B02');

INSERT INTO Staff
VALUES ('S6', 'Farid', 'Saleh', 'Mansoura', 'Assistant',8300, 'B03');

/*
Example 7.36 INSERT using defaults  -insert data in specific columns  
Insert a new row into the Staff table supplying data for the following columns: staffNo, fName, lName, position, salary, and branchNo
*/

INSERT INTO Staff (staffNo,fName, lName, position, salary, branchNo)
VALUES ('S7', 'Anne', 'Jone', 'CEO', 5000, 'B03');

/*
Example 5.37 INSERT . . . SELECT
Assume that there is a table StaffProject that contains the names of staff and the projects they manage:
*/

CREATE TABLE  staffProject(
	staffNo varchar(10) primary key not null,
	fName varchar(50),
	lName varchar(50),
	projNo varchar(10)
);

INSERT INTO staffProject
	SELECT s.staffNo, fName, lName, projNo 
	FROM Staff s, Project p
	WHERE s.staffNo = p.staffNo;

SELECT * FROM staffProject;

/*
Example 7.38 UPDATE all rows
Give all staff a 3% pay increase.
*/

UPDATE Staff 
SET salary *= 1.03;

/*
Example 7.39 UPDATE specific rows
Give all Managers a 5% pay increase.
*/

UPDATE Staff 
SET salary *= 1.05
WHERE position = 'Manager';


/*
Example 7.40 UPDATE multiple columns
Promote Samer Tamer (staffNo ‘S2’) to Manager and change his salary to £60,000.
*/

UPDATE Staff 
SET position = 'Manager', salary = 60000
WHERE staffNo = 's2';


/*
Example 7.41 DELETE specific rows
Delete all staff in branch B02.
*/

DELETE FROM staffProject 
WHERE fName = 'Samy';

/*
Example 7.42 DELETE all rows
Delete all rows from the Viewing table.
*/

DELETE FROM Project;

SELECT * FROM Project;