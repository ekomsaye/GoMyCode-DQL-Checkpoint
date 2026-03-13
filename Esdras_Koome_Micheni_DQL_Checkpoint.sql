-- =============================================
-- DQL Checkpoint: Querry
-- Employee Participation Information System
-- Microsoft SQL Server
-- =============================================

-- IMPORTANT: Run these in order!
-- Use the database created in DDL-Checkpoint
USE  CompanyCheckPoint;


-- =============================================
-- 1. A query to retrieve the names of employees who are assigned to more than one project, 
-- including the total number of projects for each employee.
-- 
-- =============================================

SELECT e.Name,COUNT(ep.Employee_Num_E) AS Total_projects 
FROM Employee e
LEFT JOIN Employee_Project ep 
ON e.Num_E=ep.Employee_Num_E
GROUP BY e.Name
HAVING COUNT(ep.Employee_Num_E)>1;


-- =============================================
-- 2.A query to retrieve the list of projects managed by each department, 
-- including the department label and manager’s name.
-- =============================================

SELECT d.Label,d.Manager_Name,p.Num_P,p.Title,p.Start_Date,p.End_Date 
FROM Project p
LEFT JOIN Department d 
ON p.Department_Num_S=d.Num_S
ORDER BY Label,Num_P DESC;


-- =============================================
-- 3.A query to retrieve the names of employees working on the project "Website Redesign," 
-- including their roles in the project.
-- =============================================

SELECT e.Name,p.Title,ep.Role FROM Employee e
LEFT JOIN Employee_Project ep 
ON e.Num_E=ep.Employee_Num_E
LEFT JOIN Project p
ON ep.Project_Num_P=p.Num_P
WHERE Title='Website Redesign';

-- =============================================
-- 4.A query to retrieve the department with the highest number of employees, 
-- including the department label, manager name, and the total number of employees.
-- =============================================
WITH DeptEmployeeCount AS (
    SELECT d.Label,d.Manager_Name,e.Department_Num_S, COUNT(e.Department_Num_S) AS Total_employees 
FROM Department d
LEFT JOIN Employee e
ON e.Department_Num_S=d.Num_S
GROUP BY Label,Manager_Name,Department_Num_S
)

SELECT Label,Manager_Name,Total_employees
FROM DeptEmployeeCount
WHERE Total_employees = (SELECT MAX(Total_employees) FROM DeptEmployeeCount)
ORDER BY   Label;




-- =============================================
-- 5.A query to retrieve the names and positions of employees earning a salary greater than 60,000, 
-- including their department names.
-- =============================================

SELECT e.Name,e.Position,e.Salary,d.Label 
FROM Employee e
LEFT JOIN Department d
ON e.Department_Num_S=d.Num_S
WHERE SALARY>60000;

-- =============================================
-- 6.A query to retrieve the number of employees assigned to each project, 
-- including the project title.
-- =============================================

SELECT ep.Project_Num_P,COUNT(ep.Employee_Num_E) AS Total_employees,p.Title
FROM Employee_Project ep
LEFT JOIN Project p 
ON ep.Project_Num_P=p.Num_P
GROUP BY Project_Num_P,Title
ORDER BY Project_Num_P;

-- =============================================
-- 7.A query to retrieve a summary of roles employees have across different projects, 
-- including the employee name, project title, and role.
-- =============================================

SELECT e.name,p.Title,p.Num_P AS Project_code,ep.Role
FROM Employee_Project ep
LEFT JOIN  Employee e
ON e.NUM_E=ep.Employee_Num_E
LEFT JOIN Project p
ON p.Num_P=ep.Project_Num_P;

-- =============================================
-- 8.A query to retrieve the total salary expenditure for each department, 
-- including the department label and manager name.
-- =============================================

SELECT d.Label,d.Manager_Name,SUM(e.Salary) AS Total_salary
FROM Department d 
LEFT JOIN  Employee e
ON d.Num_S=e.Department_Num_S
GROUP BY Label,Manager_Name;


 