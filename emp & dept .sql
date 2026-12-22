use EmployeeManagement;
create table Department(Deptid int primary key,Deptname varchar(50),Location varchar(50));
desc Department;
insert into Department values(10,"IT","Chennai"),(20,"HR","Madurai"),(30,"Finance","Coimbatore"),(40,"Sales","Chennai"),(50,"Testing","Madurai");
select * from Department;
create table Employee(Empid int primary key,Empname varchar(50),Deptid int,Salary int,Experience int,City varchar(50),foreign key(Deptid)references Department(Deptid));
desc Employee;
insert into Employee values(101, 'Arun', 10, 45000, 3, 'Chennai'),
(102, 'Priya', 20, 35000, 2, 'Madurai'),
(103, 'Karthik', 10, 60000, 5, 'Chennai'),
(104, 'Divya', 30, 50000, 4, 'Coimbatore'),
(105, 'Ravi', 40, 30000, 1, 'Chennai'),
(106, 'Meena', 20, 40000, 3, 'Madurai'),
(107, 'Suresh', 30, 70000, 7, 'Coimbatore'),
(108, 'Anitha', 10, 55000, 4, 'Madurai');
select * from Employee;
select * from Employee where Salary between 35000 and 60000;
select * from Employee order by Salary desc; 
select Deptid ,count(*) as empcount from Employee group by Deptid;
select e.Empname,d.Deptname from Employee e inner join Department d on e.Deptid=d.Deptid;
select Deptid,count(*) as employeecount from Employee group by Deptid having count(*)>1;
select * ,Salary =case 
when Salary>=50000 then "High Salary"
else "Low Salary"
end as Salary_Category from Employee;
select Deptid,avg(Salary) as avgsalary from Employee group by Deptid having avgSalary>40000;
select * from Employee where Salary=(select max(Salary) from Employee);
update Employee set Salary=Salary+5000 where Salary<40000;
select * from Employee where City="Chennai";
select Empname,Salary,Experience from Employee where Experience>3;
select Deptid,max(Salary) as highestsalary from Employee group by Deptid;
select distinct  city from Employee;
select d.Deptname,d.Deptid,d.location,e.Empname from Department d left join Employee e on d.Deptid=e.Deptid;
select * from Employee order by salary desc limit 3;
select *  from Employee where Salary between 40000 and 60000;
select Deptid,sum(Salary) as totalsalary from Employee group by Deptid ;
select d.Deptid,d.Deptname,sum(e.salary) as epmloyeesalary from Department d inner join Employee e on d.Deptid=e.Deptid  group by d.Deptid ,d.Deptname;
select d.deptname,avg(e.salary) as avgsalary from Department d inner join Employee e on e.Deptid=d.Deptid group by d.Deptname;
select * from Employee e where salary>(select avg(salary) from Employee  where Deptid=e.Deptid);
select d.Deptname ,count(e.Empid) as employeecount from Department d inner join Employee e on d.Deptid=e.deptid group by d.Deptname having count(e.Empid)>2;
select e.Empname  from Employee e left join Department d on e.Deptid=d.Deptid where d.Deptid is null;
select d.Deptname from Department d left join Employee e on d.Deptid=e.Deptid where e.Deptid is null;
select  Empname,salary,case 
when salary>=60000 then "High Salary"
when  salary >=40000 and salary< 60000 then "Medium Salary"
when salary <40000 then "Low Salary"
end as salary_category from Employee;
select Empname,deptid,salary ,rank() over( order by salary desc) as highestsalaryranking from Employee;
select Empname,Deptid,salary, rank() over(partition by Deptid order by salary desc) as groupby_salaryRanking from Employee;
select Empname,Deptid,salary,row_number( ) over(partition by deptid order by salary desc) as rowviswsalary from Employee;
create view EmployeeDetails as select e.Empname,e.Deptid,E.salary,E.Experience,e.City ,d.Deptname from Employee e inner join Department d on e.Deptid=d.Deptid;
select* from  Employeedetails;
create view IT_EmployeeDetails as select e.Empname,e.salary,e.Experience,d.Deptname from Employee e inner join Department d on e.Deptid=d.Deptid where d.deptname="IT";
SELECT * FROM IT_EmployeeDetails;
CREATE OR REPLACE VIEW DepartmentSalaryReport AS
SELECT
    d.DeptID,
    d.DeptName,
    COALESCE(SUM(e.Salary), 0) AS TotalSalary,
    COALESCE(AVG(e.Salary), 0) AS AverageSalary
FROM Department d
LEFT JOIN Employee e
    ON d.DeptID = e.DeptID
GROUP BY d.DeptID, d.DeptName;
SELECT * FROM DepartmentSalaryReport;
CREATE OR REPLACE VIEW HighSalaryEmployees AS SELECT EmpID,EmpName,DeptID,Salary,Experience,City FROM Employee WHERE Salary >= 50000;
SELECT * FROM HighSalaryEmployees;
CREATE OR REPLACE VIEW DepartmentEmployeeCount AS SELECT d.DeptID,d.DeptName, COUNT(e.EmpID) AS TotalEmployees FROM Department d LEFT JOIN Employee e ON d.DeptID = e.DeptID GROUP BY d.DeptID, d.DeptName;
SELECT * FROM DepartmentEmployeeCount;
CREATE INDEX idx_employee_salary ON Employee(Salary);
SHOW INDEX FROM Employee;
CREATE INDEX idx_employee_city ON Employee(City);
SHOW INDEX FROM Employee;
DROP PROCEDURE IF EXISTS GetAllEmployees;
DELIMITER //
CREATE PROCEDURE GetAllEmployees()
BEGIN
    SELECT * FROM Employee;
END ;
CALL GetAllEmployees();
DROP PROCEDURE IF EXISTS GetEmployeesByDepartment;
DELIMITER //
CREATE PROCEDURE GetEmployeesByDepartment(
    IN p_DeptID INT
)
BEGIN
    SELECT EmpID,EmpName,DeptID,Salary,Experience,City FROM Employee WHERE DeptID = p_DeptID;
END //
DELIMITER ;
CALL GetEmployeesByDepartment(10);
DROP PROCEDURE IF EXISTS GetEmployeesAboveSalary;
DELIMITER //
CREATE PROCEDURE GetEmployeesAboveSalary(
    IN p_Salary INT
)
BEGIN
    SELECT *
    FROM Employee
    WHERE Salary > p_Salary;
END //
DELIMITER ;
CALL GetEmployeesAboveSalary(40000);
START TRANSACTION;
UPDATE Employee
SET Salary = Salary + 1000
WHERE DeptID = 10;
SELECT * FROM Employee
WHERE DeptID = 10;
ROLLBACK;
SELECT * FROM Employee WHERE DeptID = 10;
CREATE TABLE SalaryAudit (
    AuditID INT AUTO_INCREMENT PRIMARY KEY,
    EmpID INT,
    OldSalary INT,
    NewSalary INT,
    ChangedAt TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
DESC SalaryAudit;
DROP TRIGGER IF EXISTS SalaryUpdateAudit;
DELIMITER //
CREATE TRIGGER SalaryUpdateAudit
AFTER UPDATE ON Employee
FOR EACH ROW
BEGIN
    IF OLD.Salary <> NEW.Salary THEN
        INSERT INTO SalaryAudit
        (EmpID, OldSalary, NewSalary)
        VALUES
        (OLD.EmpID, OLD.Salary, NEW.Salary);
    END IF;
END //
DELIMITER ;
SHOW TRIGGERS;
UPDATE Employee SET Salary = Salary + 1000 WHERE EmpID = 101;
SELECT * FROM SalaryAudit;
SELECT
    d.DeptName,
    COUNT(e.EmpID) AS TotalEmployees
FROM Department d
LEFT JOIN Employee e
    ON d.DeptID = e.DeptID
GROUP BY d.DeptID, d.DeptName
ORDER BY TotalEmployees DESC;
SELECT * FROM Employee;
SELECT
    d.DeptName,
    SUM(e.Salary) AS TotalSalary,
    AVG(e.Salary) AS AverageSalary,
    MAX(e.Salary) AS HighestSalary,
    MIN(e.Salary) AS LowestSalary
FROM Department d
INNER JOIN Employee e
    ON d.DeptID = e.DeptID
GROUP BY d.DeptID, d.DeptName;
SELECT * FROM DepartmentSalaryReport;
SELECT e.EmpName,d.DeptName,e.Salary FROM Employee e INNER JOIN Department d ON e.DeptID = d.DeptID WHERE e.Salary = (
    SELECT MAX(e2.Salary)
    FROM Employee e2
    WHERE e2.DeptID = e.DeptID
);
SELECT
    City,
    COUNT(*) AS TotalEmployees
FROM Employee
GROUP BY City
ORDER BY TotalEmployees DESC;
SELECT EmpID,EmpName,Experience,
    CASE
        WHEN Experience >= 5 THEN 'Senior'
        WHEN Experience >= 3 THEN 'Mid Level'
        ELSE 'Junior'
    END AS ExperienceCategory
FROM Employee;
SELECT e.EmpName,d.DeptName,e.Salary,RANK() OVER (PARTITION BY e.DeptID ORDER BY e.Salary DESC) AS SalaryRank
FROM Employee e
INNER JOIN Department d
    ON e.DeptID = d.DeptID;
SELECT e.EmpID,e.EmpName,d.DeptName,e.Salary,e.Experience,
    CASE
        WHEN e.Experience >= 5 AND e.Salary >= 60000 THEN 'Excellent'
        WHEN e.Experience >= 3 AND e.Salary >= 40000 THEN 'Good'
        ELSE 'Needs Improvement'
    END AS PerformanceCategory
FROM Employee e
INNER JOIN Department d ON e.DeptID = d.DeptID;
SELECT
    COUNT(*) AS TotalEmployees,
    SUM(Salary) AS TotalSalary,
    AVG(Salary) AS AverageSalary,
    MAX(Salary) AS HighestSalary,
    MIN(Salary) AS LowestSalary,
    AVG(Experience) AS AverageExperience
FROM Employee;
SHOW TABLES;
SELECT * FROM Employee;
SELECT * FROM Department;
SELECT * FROM SalaryAudit;
SELECT * FROM DepartmentSalaryReport;
SELECT * FROM HighSalaryEmployees;
SELECT * FROM DepartmentEmployeeCount;
SHOW PROCEDURE STATUS
WHERE Db = 'EmployeeManagement';
SHOW TRIGGERS;


