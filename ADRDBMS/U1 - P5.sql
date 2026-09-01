CREATE DATABASE `U1 - P5`;
USE `U1 - P5`;

CREATE TABLE WORKER (
    Worker_Id INT PRIMARY KEY, 
    Name VARCHAR(20), 
    Wage_Per_Hour INT NOT NULL,
    Specialised_In VARCHAR(20), 
    Manager_Id INT
);

CREATE TABLE JOB (
    Job_Id INT PRIMARY KEY,
    Type_Of_Job VARCHAR(20),
    Status VARCHAR(20)
);

CREATE TABLE JOB_ASSIGNED (
    Worker_Id INT, 
    Job_Id INT, 
    Starting_Date DATE, 
    Number_Of_Days INT,
    PRIMARY KEY (Worker_Id, Job_Id)
);

-- 1. ISERT WORKERS 

INSERT INTO WORKER VALUES 
(1, 'John Doe', 25, 'Plumbing', NULL),
(2, 'Jane Smith', 30, 'Electrical', 1),
(3, 'Bob Johnson', 20, 'Carpentry', 1),
(4, 'Alice Williams', 35, 'Masonry', 2),
(5, 'Charlie Brown', 22, 'Plumbing', 2),
(6, 'David Miller', 28, 'HVAC', 3), 
(7, 'Emily Davis', 29, 'Electrical', 3),
(8, 'Michael Wilson', 24, 'Carpentry', 3), 
(9, 'Sarah Martinez', 26, 'Plumbing', 3),
(10, 'James Anderson', 32, 'Masonry', 3), 
(11, 'Amanda Thomas', 27, 'Roofing', 4),
(12, 'Robert Taylor', 31, 'Welding', 4), 
(13, 'Megan Moore', 23, 'Painting', 4),
(14, 'William Jackson', 33, 'HVAC', 4), 
(15, 'Elizabeth Martin', 25, 'Drywall', 4),
(16, 'David Lee', 34, 'Masonry', 4), 
(17, 'Susan Thompson', 22, 'Painting', 1),
(18, 'Joseph White', 30, 'Electrical', 1), 
(19, 'Jessica Harris', 28, 'Carpentry', 1),
(20, 'Charles Clark', 26, 'Plumbing', 1), 
(21, 'Karen Lewis', 31, 'Welding', 1),
(22, 'Christopher Robinson', 29, 'Roofing', 2), 
(23, 'Nancy Walker', 24, 'Drywall', 2),
(24, 'Matthew Young', 35, 'HVAC', 2), 
(25, 'Lisa Allen', 27, 'Painting', 2),
(26, 'Daniel King', 32, 'Welding', 2), 
(27, 'Ashley Wright', 30, 'Electrical', 2);

-- 2. INSERT JOBS

INSERT INTO JOB VALUES 
(101, 'Maintenance', 'In Progress'),
(102, 'Wiring', 'In Progress'),
(103, 'Renovation', 'Complete'),
(104, 'Inspection', 'Pending'),
(105, 'Mega Project', 'In Progress'),  
(106, 'Demolition', 'In Progress'),   
(107, 'Roofing', 'Pending');          

-- 3. INSERT JOB ASSIGNMENTS 

INSERT INTO JOB_ASSIGNED VALUES 
(1, 101, '2010-05-12', 10),
(2, 102, '2011-10-05', 15),
(3, 105, '2026-01-15', 90),  
(4, 105, '2026-01-15', 90),
(5, 105, '2026-01-15', 90),  
(6, 105, '2026-01-15', 90),
(7, 105, '2026-01-15', 90),  
(8, 105, '2026-01-15', 90),
(9, 105, '2026-01-15', 90),  
(10, 105, '2026-01-15', 90),
(11, 105, '2026-01-15', 90), 
(12, 105, '2026-01-15', 90),
(13, 105, '2026-01-15', 90), 
(14, 105, '2026-01-15', 90),
(15, 105, '2026-01-15', 90), 
(16, 105, '2026-01-15', 90),
(17, 105, '2026-01-15', 90), 
(18, 105, '2026-01-15', 90),
(19, 105, '2026-01-15', 90), 
(20, 105, '2026-01-15', 90),
(21, 105, '2026-01-15', 90), 
(22, 105, '2026-01-15', 90),
(23, 105, '2026-01-15', 90), 
(24, 105, '2026-01-15', 90),
(25, 105, '2026-01-15', 90), 
(26, 105, '2026-01-15', 90),
(27, 105, '2026-01-15', 90);

-- Query 1: Display the date on which each worker is going to end his presently assigned job.

SELECT 
    WORKER.Worker_Id, 
    WORKER.Name AS Worker_Name, 
    JOB_ASSIGNED.Job_Id, 
    JOB.Type_Of_Job,
    JOB_ASSIGNED.Starting_Date, 
    JOB_ASSIGNED.Number_Of_Days,
    DATE_ADD(JOB_ASSIGNED.Starting_Date, INTERVAL JOB_ASSIGNED.Number_Of_Days DAY) AS End_Date
FROM JOB_ASSIGNED, WORKER, JOB
WHERE JOB_ASSIGNED.Worker_Id = WORKER.Worker_Id
  AND JOB_ASSIGNED.Job_Id = JOB.Job_Id
  AND JOB.Status = 'In Progress' 
  AND DATE_ADD(JOB_ASSIGNED.Starting_Date, INTERVAL JOB_ASSIGNED.Number_Of_Days DAY) >= CURDATE();

-- Query 2: Display how many days remain for each worker to finish his job.

SELECT 
    WORKER.Worker_Id, 
    WORKER.Name AS Worker_Name, 
    JOB_ASSIGNED.Job_Id,
    JOB.Type_Of_Job,
    DATEDIFF(DATE_ADD(JOB_ASSIGNED.Starting_Date, INTERVAL JOB_ASSIGNED.Number_Of_Days DAY), CURDATE()) AS Days_Remaining
FROM JOB_ASSIGNED, WORKER, JOB
WHERE JOB_ASSIGNED.Worker_Id = WORKER.Worker_Id
  AND JOB_ASSIGNED.Job_Id = JOB.Job_Id
  AND JOB.Status = 'In Progress' 
  AND DATE_ADD(JOB_ASSIGNED.Starting_Date, INTERVAL JOB_ASSIGNED.Number_Of_Days DAY) >= CURDATE();

-- Query 3. Display the STARTING_DATE in the following format – ‘The fifth day of the month of October, 2011’.

SELECT Worker_Id, Job_Id,
DATE_FORMAT(Starting_Date, 'The %D day of the month of %M, %Y') AS Formatted_Starting_Date
FROM JOB_ASSIGNED;

-- 4. Change the status to ‘Complete’ for all those jobs, which started in 2010.

-- -- Step 1: Execute the UPDATE query using simple dot notation
UPDATE JOB, JOB_ASSIGNED
SET JOB.Status = 'Complete'
WHERE JOB.Job_Id = JOB_ASSIGNED.Job_Id
  AND YEAR(JOB_ASSIGNED.Starting_Date) = 2010;

-- -- Step 2: Verification Query to see the updated status alongside the 2010 start date
SELECT 
    JOB.Job_Id, 
    JOB.Type_Of_Job, 
    JOB.Status, 
    JOB_ASSIGNED.Starting_Date
FROM JOB, JOB_ASSIGNED
WHERE JOB.Job_Id = JOB_ASSIGNED.Job_Id
  AND YEAR(JOB_ASSIGNED.Starting_Date) = 2010;

-- Query 5: Display details of all those jobs where at least 25 workers are working.

SELECT 
    JOB.Job_Id, 
    JOB.Type_Of_Job, 
    JOB.Status, 
    COUNT(JOB_ASSIGNED.Worker_Id) AS Total_Workers
FROM JOB, JOB_ASSIGNED
WHERE JOB.Job_Id = JOB_ASSIGNED.Job_Id
GROUP BY JOB.Job_Id, JOB.Type_Of_Job, JOB.Status
HAVING COUNT(JOB_ASSIGNED.Worker_Id) >= 25;

-- Query 6. Display all those jobs that have already been completed.

SELECT * 
FROM JOB 
WHERE Status = 'Complete';

-- Query 7: Find all the jobs, which will begin within the next two weeks.

SELECT DISTINCT 
    JOB.Job_Id, 
    JOB.Type_Of_Job, 
    JOB.Status, 
    JOB_ASSIGNED.Starting_Date
FROM JOB, JOB_ASSIGNED
WHERE JOB.Job_Id = JOB_ASSIGNED.Job_Id
  AND JOB_ASSIGNED.Starting_Date BETWEEN CURDATE() AND DATE_ADD(CURDATE(), INTERVAL 14 DAY);