DROP DATABASE IF EXISTS OperatorLab;
CREATE DATABASE OperatorLab;
USE OperatorLab;

CREATE TABLE Employees (
    EmployeeID INT PRIMARY KEY,
    Name VARCHAR(50),
    Age INT,
    Salary DECIMAL(10, 2),
    Department VARCHAR(50),
    HireDate DATE,
    Address VARCHAR(100)
);

CREATE TABLE Departments (
    DepartmentID INT PRIMARY KEY,
    DepartmentName VARCHAR(50),
    EmployeeID INT,
    FOREIGN KEY (EmployeeID) REFERENCES Employees(EmployeeID)
);

INSERT INTO Employees (EmployeeID, Name, Age, Salary, Department, HireDate, Address) VALUES
(1001, 'Ashish', 28, 60000, 'IT', '2024-05-01', '123 Main St, New York'),
(1002, 'Binay', 45, 80000, 'HR', '2020-07-15', '456 Elm St, Chicago'),
(1003, 'Charlie', 32, 55000, 'Finance', '2022-01-10', '789 Oak St, Los Angeles'),
(1004, 'Dhruv', 38, 75000, 'HR', '2021-10-30', '101 Pine St, New York');

INSERT INTO Departments (DepartmentID, DepartmentName, EmployeeID) VALUES
(1, 'IT', 1001),
(2, 'HR', 1002),
(3, 'Finance', 1003);


SELECT Name, Salary + (Salary * 0.10) AS Salary_With_Bonus
FROM Employees;
-- Ashish, 66000.00
-- Binay, 88000.00
-- Charlie, 60500.00
-- Dhruv, 82500.00


SELECT Name, Salary - (Salary * 0.15) AS Salary_After_Tax
FROM Employees;
-- Ashish, 51000.00
-- Binay, 68000.00
-- Charlie, 46750.00
-- Dhruv, 63750.00


SELECT Name, Salary * 12 AS Yearly_Salary
FROM Employees;
-- Ashish, 720000.00
-- Binay, 960000.00
-- Charlie, 660000.00
-- Dhruv, 900000.00


SELECT Name, Age % 5 AS Age_Remainder
FROM Employees;
-- Ashish, 3
-- Binay, 0
-- Charlie, 2
-- Dhruv, 3


SELECT Name, Age, Salary, Department
FROM Employees
WHERE Age > 30 AND Salary > 50000;
-- Binay, 45, 80000.00, HR
-- Charlie, 32, 55000.00, Finance
-- Dhruv, 38, 75000.00, HR


SELECT Name, Department, Salary
FROM Employees
WHERE Department = 'HR' OR Salary > 70000;
-- Binay, HR, 80000.00
-- Dhruv, HR, 75000.00


SELECT Name, Address
FROM Employees
WHERE NOT Address LIKE '%New York%';
-- Binay, 456 Elm St, Chicago
-- Charlie, 789 Oak St, Los Angeles


SELECT Name, Salary, Department
FROM Employees
WHERE Salary = 60000;
-- Ashish, 60000.00, IT


SELECT Name, Department, Salary
FROM Employees
WHERE Department <> 'IT';
-- Binay, HR, 80000.00
-- Charlie, Finance, 55000.00
-- Dhruv, HR, 75000.00


SELECT Name, Age, Salary, Department
FROM Employees
WHERE Age < 32 AND Salary > 50000;
-- Ashish, 28, 60000.00, IT


SELECT Name, Age, Department
FROM Employees
WHERE Age BETWEEN 25 AND 35;
-- Ashish, 28, IT
-- Charlie, 32, Finance


SELECT Name, Department, Salary
FROM Employees
WHERE Department IN ('HR', 'IT', 'Finance');
-- Ashish, IT, 60000.00
-- Binay, HR, 80000.00
-- Charlie, Finance, 55000.00
-- Dhruv, HR, 75000.00


SELECT Name, Department, Salary
FROM Employees
WHERE Name LIKE 'A%';
-- Ashish, IT, 60000.00


SELECT Name, Address
FROM Employees
WHERE Address IS NULL;
-- (no records)


CREATE TABLE IF NOT EXISTS Employees2022 AS SELECT * FROM Employees;
CREATE TABLE IF NOT EXISTS Employees2023 AS SELECT * FROM Employees;

UPDATE Employees2023
SET Department = 'HR'
WHERE EmployeeID = 1001;

INSERT INTO Employees2023 (EmployeeID, Name, Age, Salary, Department, HireDate, Address)
VALUES (1005, 'Esha', 29, 62000, 'IT', '2023-01-10', '202 Cedar St, Miami');


SELECT Name, Department
FROM Employees2022
WHERE Department = 'HR'
UNION
SELECT Name, Department
FROM Employees2023
WHERE Department = 'HR';
-- Binay, HR
-- Dhruv, HR
-- Ashish, HR


SELECT e2022.Name, e2022.Department
FROM Employees2022 e2022
INNER JOIN Employees2023 e2023
ON e2022.EmployeeID = e2023.EmployeeID
WHERE e2022.Department = 'IT' AND e2023.Department = 'IT';
-- Ashish, IT


SELECT e2023.Name, e2023.Department
FROM Employees2023 e2023
LEFT JOIN Employees2022 e2022
ON e2023.EmployeeID = e2022.EmployeeID
WHERE e2022.EmployeeID IS NULL;
-- Esha, IT
