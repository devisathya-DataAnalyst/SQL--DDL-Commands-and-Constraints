-- Assignment 1

CREATE DATABASE employee;

USE employee;

CREATE TABLE Departments (
    department_id INT PRIMARY KEY,
    department_name VARCHAR(100)
);

CREATE TABLE Location (
    location_id INT PRIMARY KEY AUTO_INCREMENT,
    location_name VARCHAR(100) NOT NULL UNIQUE
);


CREATE TABLE Employees (
    employee_id INT PRIMARY KEY,
    Employee_name VARCHAR(100) NOT NULL,
    Gender CHAR(1),
    Age INT,
    Hire_date DATE DEFAULT (CURRENT_DATE),
    Designation VARCHAR(100),
    Salary DECIMAL(10,2),
    department_id INT,
    location_id INT,

    FOREIGN KEY (department_id)
        REFERENCES Departments(department_id),

    FOREIGN KEY (location_id)
        REFERENCES Location(location_id)
);
DESCRIBE Employees;
SHOW CREATE TABLE Employees;
INSERT INTO Employees
(employee_id, Employee_name, Gender, Age, Hire_date, Designation, Salary, department_id, location_id)
VALUES
(101, 'Arun Kumar', 'M', 28, '2022-05-10', 'Accountant', 35000.00, 1, 1),
(102, 'Priya Sharma', 'F', 26, '2023-01-15', 'HR Executive', 40000.00, 2, 2),
(103, 'Rahul Raj', 'M', 30, '2021-08-20', 'Data Analyst', 55000.00, 3, 1),
(104, 'Divya S', 'F', 27, '2022-11-05', 'Software Developer', 60000.00, 3, 3),
(105, 'Karthik M', 'M', 32, '2020-03-12', 'Manager', 75000.00, 2, 2);
SELECT * FROM Employees;
SELECT employee_id, Employee_name, Designation, Salary
FROM Employees;
UPDATE Employees
SET Salary = 45000.00
WHERE employee_id = 102;
SELECT * FROM Employees
WHERE employee_id = 102;
DELETE FROM Employees
WHERE employee_id = 105;
SELECT * FROM Employees;
ALTER TABLE Employees
ADD Email VARCHAR(100);
DESCRIBE Employees;
ALTER TABLE Employees
MODIFY Designation VARCHAR(150);
DESCRIBE Employees;
ALTER TABLE Employees
RENAME COLUMN Employee_name TO Full_name;
DESCRIBE Employees;
ALTER TABLE Employees
ADD CONSTRAINT unique_employee_email UNIQUE (Email);
SHOW CREATE TABLE Employees;
ALTER TABLE Employees
ADD CONSTRAINT chk_salary CHECK (Salary > 0);
ALTER TABLE Employees
MODIFY Salary DECIMAL(10,2) NOT NULL;
DESCRIBE Employees;