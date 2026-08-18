CREATE DATABASE MOAMEN;
DROP DATABASE MOAMEN;

USE MOAMEN;

/*
SQL Data types: Character data
    CHARACTER can be abbreviated to CHAR 
    CHARACTER VARYING to VARCHAR.
    CHAR(n) – fixed-length character data, n characters long
    VARCHAR(n) – variable length character data, with maximum length n.
    For example,
        branchNo CHAR(4)
        address VARCHAR(30)
*/

/*
SQL Data types: Numeric Data
    NUMERIC( p, q) – Fixed point number, with user-specified precision of p digits, with q digits to the right of decimal point. 
    DEC ( p, q)      DECIMAL.
    INT              Integer.
    SMALLINT         Small integer .
    For example,
        salary DECIMAL(7,2)         example:  [ 12345,67]
        rooms SMALLINT

*/

CREATE TABLE Persons (
    PersonID int,
    LastName varchar(255),
    FirstName varchar(255),
    Address varchar(255),
    City varchar(255)
);
DROP TABLE Persons;

CREATE TABLE Students(
    StudentNumber INTEGER,
	StudentLastName CHAR (18) NOT NULL,
	StudentFirstName CHAR (18) NOT NULL,
	Email CHAR (50),
	PhoneNumber CHAR(18) DEFAULT (410-555-768),
    DeptId INTEGER
    PRIMARY KEY(StudentNumber),
    UNIQUE(Email),
    CHECK(Email LIKE 'user@gmail.com'),
    FOREIGN KEY (DeptId) REFERENCES Department(DeptId)
    ON DELETE CASCADE
    ON UPDATE SET NULL
);
