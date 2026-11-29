USE company;

-- Insert Employees (Lab 4 rows + 2 new rows for Lab 5 cases)
INSERT INTO EMPLOYEE (ssn, fname, lname, bdate, address, gender, salary, super_ssn, Dno) VALUES
(1, 'fname 1', 'lname 1', '1999-09-09', 'address 1, Alexandria', 'M', 5000.00, NULL, NULL),
(2, 'fname 2', 'lname 2', '1999-09-09', 'address 2, Alexandria', 'F', 6000.00, NULL, NULL),
(3, 'fname 3', 'lname 3', '1999-09-09', 'address 3, Cairo', 'M', 5500.00, 2, NULL),
(4, 'fname 4', 'lname 4', '1999-09-09', 'address 4, Alexandria', 'M', 4500.00, 1, NULL),
(5, 'fname 5', 'lname 5', '1999-09-09', 'address 5, Cairo', 'F', 3500.00, 1, NULL),
(6, 'fname 6', 'lname 6', '1999-09-09', 'address 6, Alexandria', 'M', 2500.00, 4, NULL),
(7, 'fname 7', 'lname 7', '1998-04-12', 'address 7, Alexandria', 'F', 7500.00, 1, NULL),
(8, 'fname 8', 'lname 8', '2000-11-20', 'address 8, Cairo', 'M', 4200.00, 7, NULL);

-- Insert Departments (Lab 4 rows + Department 40 which controls no projects)
INSERT INTO DEPARTMENT (Dnumber, Dname, mgr_ssn, mgr_start_date) VALUES
(10, 'Dname 1', 1, '2020-01-01'),
(20, 'Dname 2', 2, '2020-01-01'),
(30, 'Dname 3', 3, '2020-01-01'),
(40, 'Dname 4', 7, '2023-06-01');

-- Assign Employees to Departments (Department 30 remains at 0 employees)
UPDATE EMPLOYEE SET Dno = 10 WHERE ssn IN (1, 4, 5, 6);
UPDATE EMPLOYEE SET Dno = 20 WHERE ssn IN (2, 3);
UPDATE EMPLOYEE SET Dno = 40 WHERE ssn IN (7, 8);

-- Insert Projects (Project 400 has 0 workers in WORKS_ON)
INSERT INTO PROJECT (Pnumber, Pname, Plocation, Dno) VALUES
(100, 'Pname 1', 'Plocation 1', 10),
(200, 'Pname 2', 'Plocation 2', 20),
(300, 'Pname 3', 'Plocation 3', 10),
(400, 'Pname 4', 'Plocation 4', 30);

-- Insert WORKS_ON (Employees 7 and 8 work on no projects;
-- Employee 4 works on all projects of Department 10: P100 and P300)
INSERT INTO WORKS_ON (essn, Pno, hours) VALUES
(1, 100, 10.00),
(1, 200, 15.00),
(2, 200, 20.00),
(3, 200, 10.00),
(4, 100, 15.00),
(4, 300, 10.00),
(5, 100, 10.00),
(6, 300, 5.00);

-- Insert DEPENDENT (Lab 4 rows + 'lname 1' matching EMPLOYEE.lname)
INSERT INTO DEPENDENT (essn, dependent_name, gender, bdate, relationship) VALUES
(1, 'Dependent 1', 'M', '2020-01-01', 'Son'),
(1, 'Dependent 2', 'F', '2022-05-10', 'Daughter'),
(2, 'Dependent 3', 'F', '1998-03-15', 'Wife'),
(3, 'lname 1', 'M', '2021-06-15', 'Son');