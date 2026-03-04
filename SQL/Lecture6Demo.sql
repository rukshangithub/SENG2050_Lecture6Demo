CREATE DATABASE Lecture6Demo;

USE Lecture6Demo;

-- Example 1
CREATE TABLE Account (
	accNo 	CHAR(5) PRIMARY KEY,
    accName	VARCHAR(100),
    balance	FLOAT
);

INSERT INTO Account (accNo, accName, balance) VALUES ('10001', 'Peter Wang', 1000.0);
INSERT INTO Account (accNo, accName, balance) VALUES ('10002', 'Mary Wang', 1000.0);

SELECT * FROM Account;


START TRANSACTION;
	UPDATE Account
    SET balance = balance + 100
    WHERE accNo = '10001';
    
	UPDATE Account
    SET balance = balance - 100
    WHERE accNo = '10002';
    
COMMIT;


-- Example 2
CREATE TABLE Employee (
	eno		INT	PRIMARY KEY,
    ename	VARCHAR(100),
    salary	DOUBLE,
    manager INT REFERENCES Employee
);



-- Employees must have a salary less than their manager
DELIMITER $$

CREATE TRIGGER check_salary_emp_manager_on_insert
AFTER INSERT ON Employee
FOR EACH ROW
BEGIN
	DECLARE managerSalary DOUBLE;
    
    SELECT m.salary INTO managerSalary
    FROM Employee e, Employee m
    WHERE e.eno = NEW.eno AND m.eno = e.manager;
    
	IF NEW.salary > managerSalary THEN
		SIGNAL SQLSTATE '45000'
            SET MESSAGE_TEXT = 'Employees salary is greater than manager''s salary', 
                MYSQL_ERRNO = 10003;
	END IF;
END $$

INSERT INTO Employee (eno, ename, salary, manager) VALUES (100, 'Peter Wang', 100000.0, null); -- Pass
INSERT INTO Employee (eno, ename, salary, manager) VALUES (102, 'Mary Wang', 90000.0, 100); -- Pass
INSERT INTO Employee (eno, ename, salary, manager) VALUES (103, 'Kate Wang', 100000.0, 102); -- Fail

UPDATE Employee
SET salary = 150000
WHERE eno = 102;

SELECT * FROM Employee;

DROP TABLE Employee;

DELIMITER $$

CREATE TRIGGER check_salary_emp_manager_on_update
AFTER UPDATE ON employee
FOR EACH ROW
BEGIN
	DECLARE managerSalary DOUBLE;
    
    SELECT m.salary INTO managerSalary
    FROM Employee e, Employee m
    WHERE e.eno = NEW.eno AND m.eno = e.manager;
    
	IF NEW.salary > managerSalary THEN
		SIGNAL SQLSTATE '45000'
            SET MESSAGE_TEXT = 'Employees salary is greater than manager''s salary', 
                MYSQL_ERRNO = 10003;
	END IF;
END $$

