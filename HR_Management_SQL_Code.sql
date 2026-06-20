# HR Management System Database Project (15 Tables with Sample Records)

sql
-- ================================================================
--        HR MANAGEMENT SYSTEM DATABASE PROJECT
-- ================================================================
CREATE DATABASE HRManagementDB;
USE HRManagementDB;

-- ================================================================
-- 1.Department TABLE
-- ================================================================
CREATE TABLE Departments (
    department_id INT PRIMARY KEY,
    department_name VARCHAR(50) NOT NULL,
    location VARCHAR(50)
);
INSERT INTO Departments VALUES
(1,'Human Resources','Hyderabad'),
(2,'Information Technology','Chennai'),
(3,'Finance','Bangalore'),
(4,'Marketing','Mumbai'),
(5,'Sales','Pune'),
(6,'Operations','Delhi'),
(7,'Administration','Kolkata'),
(8,'Training','Hyderabad'),
(9,'Customer Support','Chennai'),
(10,'Research and Development','Bangalore');
select * from Departments;
-- ===========================================================
-- 2.Designation table
-- ===========================================================
CREATE TABLE Designations (
    designation_id INT PRIMARY KEY,
    designation_name VARCHAR(50),
    basic_salary DECIMAL(10,2)
);
-- =============================================================
-- 3.Employees table
-- =============================================================
CREATE TABLE Employees (
    employee_id INT PRIMARY KEY,
    first_name VARCHAR(50),
    last_name VARCHAR(50),
    gender VARCHAR(10),
    phone VARCHAR(15),
    email VARCHAR(100),
    hire_date DATE,
    department_id INT,
    designation_id INT,
    salary DECIMAL(10,2),
    FOREIGN KEY (department_id) REFERENCES Departments(department_id),
    FOREIGN KEY (designation_id) REFERENCES Designations(designation_id)
);
SHOW TABLES;

-- =======================================================================
-- 4.Candidates.table
-- ========================================================================

CREATE TABLE Candidates (
    candidate_id INT PRIMARY KEY,
    first_name VARCHAR(50),
    last_name VARCHAR(50),
    gender VARCHAR(10),
    phone VARCHAR(15),
    email VARCHAR(100),
    qualification VARCHAR(50),
    experience_years INT,
    applied_position VARCHAR(50),
    application_date DATE
);
-- ===================================================================
-- 5.Recruitment table
-- ===================================================================

CREATE TABLE Recruitment (
    recruitment_id INT PRIMARY KEY,
    candidate_id INT,
    job_position VARCHAR(50),
    recruitment_status VARCHAR(30),
    recruiter_name VARCHAR(50),
    recruitment_date DATE,
    FOREIGN KEY (candidate_id) REFERENCES Candidates(candidate_id)
);
-- =====================================================================
-- 6.Interviews table
-- =====================================================================

CREATE TABLE Interviews (
    interview_id INT PRIMARY KEY,
    candidate_id INT,
    interviewer_name VARCHAR(50),
    interview_date DATE,
    interview_type VARCHAR(30),
    interview_result VARCHAR(30),
    remarks VARCHAR(100),
    FOREIGN KEY (candidate_id) REFERENCES Candidates(candidate_id)
);
-- ======================================================================
-- 7.Attendance table
-- ======================================================================

CREATE TABLE Attendance (
    attendance_id INT PRIMARY KEY,
    employee_id INT,
    attendance_date DATE,
    check_in TIME,
    check_out TIME,
    status VARCHAR(20),
    FOREIGN KEY (employee_id) REFERENCES Employees(employee_id)
);
-- ======================================================================
-- 8.Payroll table
-- ======================================================================

CREATE TABLE Payroll (
    payroll_id INT PRIMARY KEY,
    employee_id INT,
    basic_salary DECIMAL(10,2),
    bonus DECIMAL(10,2),
    deductions DECIMAL(10,2),
    net_salary DECIMAL(10,2),
    payment_date DATE,
    FOREIGN KEY (employee_id) REFERENCES Employees(employee_id)
);
-- =======================================================================
-- 9.Leave_Types table
-- =======================================================================

CREATE TABLE Leave_Types (
    leave_type_id INT PRIMARY KEY,
    leave_type_name VARCHAR(50),
    max_days_allowed INT,
    description VARCHAR(100)
);
SHOW TABLES;
-- ==================================================================
-- 10.Leave_Request table
-- ==================================================================

CREATE TABLE Leave_Requests (
    leave_request_id INT PRIMARY KEY,
    employee_id INT,
    leave_type_id INT,
    start_date DATE,
    end_date DATE,
    reason VARCHAR(100),
    leave_status VARCHAR(20),
    FOREIGN KEY (employee_id) REFERENCES Employees(employee_id),
    FOREIGN KEY (leave_type_id) REFERENCES Leave_Types(leave_type_id)
);
-- =====================================================================
-- 11.Appraisals table
-- =====================================================================

CREATE TABLE Appraisals (
    appraisal_id INT PRIMARY KEY,
    employee_id INT,
    appraisal_date DATE,
    performance_rating INT,
    appraisal_comments VARCHAR(100),
    appraiser_name VARCHAR(50),
    FOREIGN KEY (employee_id) REFERENCES Employees(employee_id)
);
-- =====================================================================
-- 12.Training_Programs table
-- =====================================================================

CREATE TABLE Training_Programs (
    training_id INT PRIMARY KEY,
    training_name VARCHAR(100),
    trainer_name VARCHAR(50),
    start_date DATE,
    end_date DATE,
    training_duration INT,
    training_mode VARCHAR(20)
);
-- =======================================================================
-- 13.Employee_Training table
-- =======================================================================

CREATE TABLE Employee_Training (
    employee_training_id INT PRIMARY KEY,
    employee_id INT,
    training_id INT,
    completion_status VARCHAR(20),
    score DECIMAL(5,2),
    completion_date DATE,
    FOREIGN KEY (employee_id) REFERENCES Employees(employee_id),
    FOREIGN KEY (training_id) REFERENCES Training_Programs(training_id)
);
-- ===========================================================================
-- 14.Projects table
-- ===========================================================================

CREATE TABLE Projects (
    project_id INT PRIMARY KEY,
    project_name VARCHAR(100),
    project_description VARCHAR(200),
    start_date DATE,
    end_date DATE,
    project_status VARCHAR(20),
    project_budget DECIMAL(12,2)
);
-- ===========================================================================
-- 15.Employee_Projects table
-- ==========================================================================

CREATE TABLE Employee_Projects (
    employee_project_id INT PRIMARY KEY,
    employee_id INT,
    project_id INT,
    role_in_project VARCHAR(50),
    assigned_date DATE,
    project_hours INT,
    FOREIGN KEY (employee_id) REFERENCES Employees(employee_id),
    FOREIGN KEY (project_id) REFERENCES Projects(project_id)
);
SHOW TABLES;
INSERT INTO Designations VALUES
(1,'HR Manager',60000),
(2,'HR Executive',40000),
(3,'Software Engineer',50000),
(4,'Senior Software Engineer',70000),
(5,'Team Lead',80000),
(6,'Project Manager',90000),
(7,'Business Analyst',55000),
(8,'Accountant',45000),
(9,'Marketing Executive',40000),
(10,'Sales Executive',35000),
(11,'Operations Manager',65000),
(12,'Support Engineer',38000),
(13,'Database Administrator',75000),
(14,'Data Analyst',60000),
(15,'Data Scientist',85000);
SELECT * FROM Designations;
SELECT COUNT(*) FROM Designations;
INSERT INTO Employees VALUES
(1,'Ravi','Kumar','Male','9876543201','ravi@gmail.com','2024-01-10',2,3,50000),
(2,'Priya','Reddy','Female','9876543202','priya@gmail.com','2024-01-15',1,2,40000),
(3,'Arjun','Sai','Male','9876543203','arjun@gmail.com','2024-02-01',2,4,70000),
(4,'Sneha','Rao','Female','9876543204','sneha@gmail.com','2024-02-10',4,9,40000),
(5,'Kiran','Kumar','Male','9876543205','kiran@gmail.com','2024-03-05',5,10,35000),
(6,'Divya','Sharma','Female','9876543206','divya@gmail.com','2024-03-12',3,8,45000),
(7,'Vikram','Reddy','Male','9876543207','vikram@gmail.com','2024-04-01',2,13,75000),
(8,'Anitha','Devi','Female','9876543208','anitha@gmail.com','2024-04-15',1,1,60000),
(9,'Rahul','Varma','Male','9876543209','rahul@gmail.com','2024-05-01',10,14,60000),
(10,'Pooja','Naidu','Female','9876543210','pooja@gmail.com','2024-05-10',10,15,85000);
SELECT COUNT(*) FROM Employees;
INSERT INTO Candidates VALUES
(1,'Rahul','Kumar','Male','9876543301','rahul@gmail.com','B.Tech',2,'Software Engineer','2025-01-10'),
(2,'Anjali','Reddy','Female','9876543302','anjali@gmail.com','MBA',1,'HR Executive','2025-01-12'),
(3,'Vikas','Sai','Male','9876543303','vikas@gmail.com','B.Tech',3,'Data Analyst','2025-01-15'),
(4,'Sneha','Sharma','Female','9876543304','sneha@gmail.com','MCA',2,'Software Engineer','2025-01-18'),
(5,'Karthik','Rao','Male','9876543305','karthik@gmail.com','B.Sc',1,'Support Engineer','2025-01-20');
INSERT INTO Candidates VALUES
(6,'Pooja','Naidu','Female','9876543306','pooja@gmail.com','MBA',2,'HR Manager','2025-01-22'),
(7,'Arun','Kumar','Male','9876543307','arun@gmail.com','B.Tech',1,'Software Engineer','2025-01-25'),
(8,'Divya','Reddy','Female','9876543308','divya@gmail.com','MCA',2,'Database Administrator','2025-01-28'),
(9,'Ramesh','Varma','Male','9876543309','ramesh@gmail.com','B.Tech',3,'Data Scientist','2025-02-01'),
(10,'Keerthi','Devi','Female','9876543310','keerthi@gmail.com','MBA',1,'Business Analyst','2025-02-03');
SELECT COUNT(*) FROM Candidates;
INSERT INTO Recruitment VALUES
(1,1,'Software Engineer','Selected','Ramesh','2025-02-10'),
(2,2,'HR Executive','Selected','Suresh','2025-02-11'),
(3,3,'Data Analyst','Pending','Kiran','2025-02-12'),
(4,4,'Software Engineer','Selected','Ramesh','2025-02-13'),
(5,5,'Support Engineer','Rejected','Suresh','2025-02-14'),
(6,6,'HR Manager','Selected','Kiran','2025-02-15'),
(7,7,'Software Engineer','Pending','Ramesh','2025-02-16'),
(8,8,'Database Administrator','Selected','Suresh','2025-02-17'),
(9,9,'Data Scientist','Pending','Kiran','2025-02-18'),
(10,10,'Business Analyst','Selected','Ramesh','2025-02-19');
SELECT COUNT(*) FROM Recruitment;
INSERT INTO Interviews VALUES
(1,1,'Ravi Kumar','2025-02-20','Technical','Pass','Good technical skills'),
(2,2,'Priya Sharma','2025-02-21','HR','Pass','Good communication'),
(3,3,'Arjun Rao','2025-02-22','Technical','Pending','Awaiting final round'),
(4,4,'Ravi Kumar','2025-02-23','Technical','Pass','Strong coding skills'),
(5,5,'Priya Sharma','2025-02-24','HR','Fail','Needs improvement'),
(6,6,'Arjun Rao','2025-02-25','Managerial','Pass','Leadership qualities'),
(7,7,'Ravi Kumar','2025-02-26','Technical','Pending','Second round pending'),
(8,8,'Priya Sharma','2025-02-27','Technical','Pass','Database knowledge good'),
(9,9,'Arjun Rao','2025-02-28','Technical','Pending','Under review'),
(10,10,'Ravi Kumar','2025-03-01','HR','Pass','Good analytical skills');
SELECT COUNT(*) FROM Interviews;
INSERT INTO Attendance VALUES
(1,1,'2025-06-01','09:00:00','18:00:00','Present'),
(2,2,'2025-06-01','09:10:00','18:05:00','Present'),
(3,3,'2025-06-01','09:15:00','18:00:00','Present'),
(4,4,'2025-06-01','09:05:00','18:10:00','Present'),
(5,5,'2025-06-01','09:20:00','18:00:00','Present'),
(6,6,'2025-06-01','09:00:00','18:00:00','Present'),
(7,7,'2025-06-01','09:25:00','18:05:00','Present'),
(8,8,'2025-06-01','09:00:00','18:00:00','Present'),
(9,9,'2025-06-01','09:30:00','18:10:00','Present'),
(10,10,'2025-06-01','09:00:00','18:00:00','Present');
select count(*) from Attendance;
INSERT INTO Payroll VALUES
(1,1,50000,5000,2000,53000,'2025-06-30'),
(2,2,40000,3000,1000,42000,'2025-06-30'),
(3,3,70000,5000,3000,72000,'2025-06-30'),
(4,4,40000,2000,1000,41000,'2025-06-30'),
(5,5,35000,1500,500,36000,'2025-06-30'),
(6,6,45000,2500,1000,46500,'2025-06-30'),
(7,7,75000,5000,2500,77500,'2025-06-30'),
(8,8,60000,4000,2000,62000,'2025-06-30'),
(9,9,60000,3000,1500,61500,'2025-06-30'),
(10,10,85000,5000,3000,87000,'2025-06-30');
SELECT COUNT(*) FROM Payroll;
INSERT INTO Leave_Types VALUES
(1,'Sick Leave',12,'Medical leave'),
(2,'Casual Leave',10,'Personal work'),
(3,'Earned Leave',15,'Paid leave'),
(4,'Maternity Leave',90,'For female employees'),
(5,'Paternity Leave',15,'For male employees'),
(6,'Bereavement Leave',7,'Family emergency'),
(7,'Study Leave',30,'Higher education'),
(8,'Compensatory Leave',5,'Extra work compensation'),
(9,'Marriage Leave',10,'Marriage purpose'),
(10,'Vacation Leave',20,'Holiday leave');
SELECT COUNT(*) FROM Leave_Types;
INSERT INTO Leave_Requests VALUES
(1,1,1,'2025-06-01','2025-06-02','Fever','Approved'),
(2,2,2,'2025-06-05','2025-06-06','Personal work','Approved'),
(3,3,3,'2025-06-10','2025-06-12','Vacation','Pending'),
(4,4,1,'2025-06-15','2025-06-16','Medical checkup','Approved'),
(5,5,2,'2025-06-18','2025-06-18','Family function','Rejected'),
(6,6,3,'2025-06-20','2025-06-22','Trip','Approved'),
(7,7,1,'2025-06-25','2025-06-26','Health issue','Pending'),
(8,8,2,'2025-06-27','2025-06-28','Personal work','Approved'),
(9,9,3,'2025-06-29','2025-07-01','Vacation','Approved'),
(10,10,1,'2025-07-02','2025-07-03','Fever','Pending');
SELECT COUNT(*) FROM Leave_Requests;
INSERT INTO Appraisals VALUES
(1,1,'2025-06-30',4,'Good Performance','HR Manager'),
(2,2,'2025-06-30',5,'Excellent Performance','HR Manager'),
(3,3,'2025-06-30',3,'Average Performance','HR Manager'),
(4,4,'2025-06-30',4,'Good Communication','HR Manager'),
(5,5,'2025-06-30',2,'Needs Improvement','HR Manager'),
(6,6,'2025-06-30',5,'Outstanding Work','HR Manager'),
(7,7,'2025-06-30',4,'Good Technical Skills','HR Manager'),
(8,8,'2025-06-30',5,'Excellent Leadership','HR Manager'),
(9,9,'2025-06-30',3,'Satisfactory','HR Manager'),
(10,10,'2025-06-30',5,'Top Performer','HR Manager');
SELECT COUNT(*) FROM Appraisals;
INSERT INTO Training_Programs VALUES
(1,'SQL Training','Ravi Kumar','2025-01-01','2025-01-05',5,'Online'),
(2,'Python Basics','Priya Sharma','2025-01-10','2025-01-15',6,'Offline'),
(3,'Data Analytics','Arjun Rao','2025-02-01','2025-02-07',7,'Online'),
(4,'Leadership Skills','Sneha Devi','2025-02-10','2025-02-12',3,'Offline'),
(5,'Communication Skills','Kiran Kumar','2025-03-01','2025-03-03',3,'Online'),
(6,'Project Management','Ramesh Rao','2025-03-10','2025-03-15',6,'Offline'),
(7,'Advanced SQL','Vikram Reddy','2025-04-01','2025-04-05',5,'Online'),
(8,'Power BI','Divya Sharma','2025-04-10','2025-04-15',6,'Offline'),
(9,'Machine Learning','Anitha Devi','2025-05-01','2025-05-07',7,'Online'),
(10,'Generative AI','Rahul Varma','2025-05-10','2025-05-15',6,'Offline');
SELECT COUNT(*) FROM Training_Programs;
INSERT INTO Employee_Training VALUES
(1,1,1,'Completed',85,'2025-01-05'),
(2,2,2,'Completed',90,'2025-01-15'),
(3,3,3,'Completed',88,'2025-02-07'),
(4,4,4,'Completed',80,'2025-02-12'),
(5,5,5,'Completed',75,'2025-03-03'),
(6,6,6,'Completed',92,'2025-03-15'),
(7,7,7,'Completed',89,'2025-04-05'),
(8,8,8,'Completed',87,'2025-04-15'),
(9,9,9,'Completed',91,'2025-05-07'),
(10,10,10,'Completed',95,'2025-05-15');
SELECT COUNT(*) FROM Employee_Training;
INSERT INTO Projects VALUES
(1,'HR Portal','Employee Management System','2025-01-01','2025-06-30','Completed',500000),
(2,'Payroll Automation','Salary Processing','2025-02-01','2025-07-31','Ongoing',400000),
(3,'Attendance Tracker','Attendance Monitoring','2025-03-01','2025-08-31','Ongoing',300000),
(4,'Recruitment System','Hiring Process Automation','2025-04-01','2025-09-30','Ongoing',450000),
(5,'Training Portal','Employee Learning Platform','2025-05-01','2025-10-31','Ongoing',350000),
(6,'CRM Upgrade','Customer Management','2025-01-15','2025-06-15','Completed',600000),
(7,'Data Analytics','Business Reports','2025-02-15','2025-07-15','Ongoing',550000),
(8,'AI Chatbot','Support Automation','2025-03-15','2025-08-15','Ongoing',700000),
(9,'Inventory System','Stock Management','2025-04-15','2025-09-15','Ongoing',450000),
(10,'Finance Dashboard','Financial Reports','2025-05-15','2025-10-15','Ongoing',500000);
SELECT COUNT(*) FROM Projects;
INSERT INTO Employee_Projects VALUES
(1,1,1,'Developer','2025-01-01',120),
(2,2,2,'HR Coordinator','2025-02-01',100),
(3,3,3,'Developer','2025-03-01',130),
(4,4,4,'Tester','2025-04-01',90),
(5,5,5,'Support Engineer','2025-05-01',80),
(6,6,6,'Accountant','2025-01-15',110),
(7,7,7,'DBA','2025-02-15',140),
(8,8,8,'Team Lead','2025-03-15',150),
(9,9,9,'Data Analyst','2025-04-15',125),
(10,10,10,'Data Scientist','2025-05-15',160);
SELECT COUNT(*) FROM Employee_Projects;
SHOW TABLES;
SELECT COUNT(*) FROM Employees;
SELECT COUNT(*) FROM Candidates;
SELECT COUNT(*) FROM Recruitment;
SELECT COUNT(*) FROM Interviews;
SELECT COUNT(*) FROM Projects;

SELECT e.employee_id,
       e.first_name,
       d.department_name
FROM Employees e
INNER JOIN Departments d
ON e.department_id = d.department_id;

SELECT e.employee_id,
       e.first_name,
       dg.designation_name,
       e.salary
FROM Employees e
INNER JOIN Designations dg
ON e.designation_id = dg.designation_id;

SELECT e.employee_id,
       e.first_name,
       p.net_salary
FROM Employees e
INNER JOIN Payroll p
ON e.employee_id = p.employee_id;

SELECT e.first_name,
       lr.leave_status,
       lr.start_date,
       lr.end_date
FROM Employees e
INNER JOIN Leave_Requests lr
ON e.employee_id = lr.employee_id;

SELECT e.first_name,
       p.project_name,
       ep.role_in_project
FROM Employees e
INNER JOIN Employee_Projects ep
ON e.employee_id = ep.employee_id
INNER JOIN Projects p
ON ep.project_id = p.project_id;

SELECT * FROM Employees
WHERE salary > 50000;

SELECT * FROM Employees
ORDER BY salary DESC;

SELECT department_id, COUNT(*) AS total_employees
FROM Employees
GROUP BY department_id;

SELECT department_id, COUNT(*) AS total_employees
FROM Employees
GROUP BY department_id
HAVING COUNT(*) >= 1;

SELECT DISTINCT leave_status
FROM Leave_Requests;

SELECT DISTINCT department_id
FROM Employees;

SELECT AVG(salary) FROM Employees;
SELECT MAX(salary) FROM Employees;
SELECT MIN(salary) FROM Employees;
SELECT SUM(salary) FROM Employees;
SHOW Tables;
SELECT * FROM Interviews;
-- LEFT JOIN

SELECT e.employee_id,
       e.first_name,
       d.department_name
FROM Employees e
LEFT JOIN Departments d
ON e.department_id = d.department_id;

-- RIGHT JOIN

SELECT e.employee_id,
       e.first_name,
       d.department_name
FROM Employees e
RIGHT JOIN Departments d
ON e.department_id = d.department_id;

-- Single Row Subquery

SELECT *
FROM Employees
WHERE salary >
(
    SELECT AVG(salary)
    FROM Employees
);

SELECT first_name, salary
FROM Employees
WHERE department_id IN
(
    SELECT department_id
    FROM Departments
    WHERE location = 'Chennai'
);

SELECT first_name,
       salary,
       (SELECT AVG(salary) FROM Employees) AS average_salary
FROM Employees;

DELIMITER //

CREATE PROCEDURE GetEmployeesByDepartment(
    IN dept_id INT
)
BEGIN
    SELECT *
    FROM Employees
    WHERE department_id = dept_id;
END //

DELIMITER ;

CALL GetEmployeesByDepartment(2);

CREATE TABLE Employee_Log (
    log_id INT AUTO_INCREMENT PRIMARY KEY,
    employee_id INT,
    action_message VARCHAR(100),
    action_date DATETIME
);

DELIMITER //

CREATE TRIGGER trg_employee_insert
AFTER INSERT ON Employees
FOR EACH ROW
BEGIN
    INSERT INTO Employee_Log
    (employee_id, action_message, action_date)
    VALUES
    (NEW.employee_id,
     'New Employee Added',
     NOW());
END //

DELIMITER ;

INSERT INTO Employees
VALUES
(11,'Test','User','Male',
 '9876543999',
 'test@gmail.com',
 '2025-06-12',
 2,3,50000);
 SELECT * FROM Employee_Log;
 -- ================================================================
-- INDEX
-- ================================================================

CREATE INDEX idx_employee_email
ON Employees(email);

SHOW INDEX FROM Employees;

CREATE VIEW Employee_Department_View AS
SELECT e.employee_id,
       e.first_name,
       d.department_name
FROM Employees e
INNER JOIN Departments d
ON e.department_id = d.department_id;
SELECT * FROM Employee_Department_View;
SHOW FULL TABLES
WHERE Table_type = 'VIEW';

-- WINDOW FUNCTION

SELECT employee_id,
       first_name,
       salary,
       ROW_NUMBER() OVER (ORDER BY salary DESC) AS row_num
FROM Employees;

-- WINDOW FUNCTION WITH PARTITION BY

SELECT employee_id,
       first_name,
       department_id,
       salary,
       ROW_NUMBER() OVER
       (
           PARTITION BY department_id
           ORDER BY salary DESC
       ) AS dept_rank
FROM Employees;

-- WINDOW FUNCTION - RANK()

SELECT employee_id,
       first_name,
       salary,
       RANK() OVER (ORDER BY salary DESC) AS emp_rank
FROM Employees;

-- WINDOW FUNCTION - DENSE_RANK()

SELECT employee_id,
       first_name,
       department_id,
       salary,
       DENSE_RANK() OVER
       (
           PARTITION BY department_id
           ORDER BY salary DESC
       ) AS dept_rank
FROM Employees;

-- WINDOW FUNCTION - LAG()

SELECT employee_id,
       first_name,
       salary,
       LAG(salary) OVER (ORDER BY salary) AS previous_salary
FROM Employees;

