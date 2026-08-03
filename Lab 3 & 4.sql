SELECT * FROM Staff;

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

SELECT * FROM Staff
WHERE city In('Cairo', 'Giza');

/*
Example 7.7 Range search condition (BETWEEN / NOT BETWEEN)
List all staff with a salary between £30,000 and £50,000.
*/

SELECT * FROM Staff
WHERE salary >= 30000 AND salary <= 50000;

SELECT * FROM Staff
WHERE salary BETWEEN 30000 AND 50000;


/*
Example 7.8 Set membership search condition (IN/NOT IN)
List of all managers and supervisors
*/

SELECT * FROM Staff 
WHERE position = 'Manager' OR position = 'Supervisor';

SELECT * FROM Staff
WHERE position In('Manager', 'Supervisor');


/*
Example 7.9 Pattern match search condition (LIKE/NOT LIKE)
Find all the staff whose names begin with the letter "G" or "T".
*/

SELECT * FROM Staff 
WHERE fName LIKE 'G%' OR fName LIKE 'T%';

SELECT * FROM Staff 
WHERE lName LIKE '_A%';

SELECT * FROM Staff 
WHERE fName LIKE '%R';

SELECT * FROM Staff 
WHERE fName LIKE '%am%' OR lName LIKE '%am%';

SELECT * FROM Staff 
WHERE fName LIKE '%ame%' OR lName LIKE '%ami%';

/*
Example 7.10 NULL search condition (IS NULL/IS NOT NULL)
List the details of all staff where a branch number has not been supplied.
*/

SELECT * FROM Staff 
WHERE branchNo IS NULL;

SELECT * FROM Staff 
WHERE branchNo IS NOT NULL;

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