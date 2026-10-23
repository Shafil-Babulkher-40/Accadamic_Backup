
-- 1. CREATE TABLES

CREATE TABLE Department_master (
    Dept_Code VARCHAR2(10) PRIMARY KEY,
    Dept_Name VARCHAR2(50) NOT NULL
);

CREATE TABLE Employee_master (
    EmpCode       VARCHAR2(10) PRIMARY KEY,
    Emp_Name      VARCHAR2(50) NOT NULL,
    Dept_Id       VARCHAR2(10),
    Emp_Address   VARCHAR2(100),
    DOB           DATE,
    Basic_Salary  NUMBER(10, 2),
    CONSTRAINT fk_emp_dept FOREIGN KEY (Dept_Id) REFERENCES Department_master(Dept_Code)
);

-- Insert Department 

INSERT INTO Department_master (Dept_Code, Dept_Name) VALUES ('D101', 'Human Resources');
INSERT INTO Department_master (Dept_Code, Dept_Name) VALUES ('D102', 'Information Technology');
INSERT INTO Department_master (Dept_Code, Dept_Name) VALUES ('D103', 'Finance & Accounts');
INSERT INTO Department_master (Dept_Code, Dept_Name) VALUES ('D104', 'Marketing & Sales');
INSERT INTO Department_master (Dept_Code, Dept_Name) VALUES ('D105', 'Research & Development');
INSERT INTO Department_master (Dept_Code, Dept_Name) VALUES ('D106', 'Logistics & Supply Chain');
INSERT INTO Department_master (Dept_Code, Dept_Name) VALUES ('D107', 'Legal Affairs');
INSERT INTO Department_master (Dept_Code, Dept_Name) VALUES ('D108', 'Customer Support');
INSERT INTO Department_master (Dept_Code, Dept_Name) VALUES ('D109', 'Operations');
INSERT INTO Department_master (Dept_Code, Dept_Name) VALUES ('D110', 'Quality Assurance');

SELECT * FROM department_master;
TRUNCATE TABLE department_master ;

-- Insert Employee 
INSERT INTO Employee_master (EmpCode, Emp_Name, Dept_Id, Emp_Address, DOB, Basic_Salary) 
VALUES ('E1001', 'Aarav Sharma', 'D101', '12 MG Road, Mumbai', TO_DATE('1988-05-15', 'YYYY-MM-DD'), 45000.00);

INSERT INTO Employee_master (EmpCode, Emp_Name, Dept_Id, Emp_Address, DOB, Basic_Salary) 
VALUES ('E1002', 'Priya Patel', 'D102', '45 Park Street, Kolkata', TO_DATE('1992-08-22', 'YYYY-MM-DD'), 60000.00);

INSERT INTO Employee_master (EmpCode, Emp_Name, Dept_Id, Emp_Address, DOB, Basic_Salary) 
VALUES ('E1003', 'Rohan Mehta', 'D103', '78 Ring Road, Delhi', TO_DATE('1985-11-30', 'YYYY-MM-DD'), 55000.00);

INSERT INTO Employee_master (EmpCode, Emp_Name, Dept_Id, Emp_Address, DOB, Basic_Salary) 
VALUES ('E1004', 'Ananya Singh', 'D104', '101 Brigade Road, Bengaluru', TO_DATE('1990-03-12', 'YYYY-MM-DD'), 48000.00);

INSERT INTO Employee_master (EmpCode, Emp_Name, Dept_Id, Emp_Address, DOB, Basic_Salary) 
VALUES ('E1005', 'Vikram Verma', 'D105', '33 Jubilee Hills, Hyderabad', TO_DATE('1987-07-19', 'YYYY-MM-DD'), 70000.00);

INSERT INTO Employee_master (EmpCode, Emp_Name, Dept_Id, Emp_Address, DOB, Basic_Salary) 
VALUES ('E1006', 'Sneha Reddy', 'D102', '89 FC Road, Pune', TO_DATE('1994-01-05', 'YYYY-MM-DD'), 62000.00);

INSERT INTO Employee_master (EmpCode, Emp_Name, Dept_Id, Emp_Address, DOB, Basic_Salary) 
VALUES ('E1007', 'Karan Gupta', 'D106', '12 SG Highway, Ahmedabad', TO_DATE('1991-09-25', 'YYYY-MM-DD'), 42000.00);

INSERT INTO Employee_master (EmpCode, Emp_Name, Dept_Id, Emp_Address, DOB, Basic_Salary) 
VALUES ('E1008', 'Neha Joshi', 'D105', '56 Civil Lines, Jaipur', TO_DATE('1989-12-08', 'YYYY-MM-DD'), 68000.00);

INSERT INTO Employee_master (EmpCode, Emp_Name, Dept_Id, Emp_Address, DOB, Basic_Salary) 
VALUES ('E1009', 'Rahul Nair', 'D107', '21 MG Road, Kochi', TO_DATE('1993-04-17', 'YYYY-MM-DD'), 50000.00);

INSERT INTO Employee_master (EmpCode, Emp_Name, Dept_Id, Emp_Address, DOB, Basic_Salary) 
VALUES ('E10010', 'Pooja Iyer', 'D108', '67 Anna Salai, Chennai', TO_DATE('1995-06-30', 'YYYY-MM-DD'), 38000.00);

COMMIT;

-- changed data

-- Insert Department 

INSERT INTO Department_master (Dept_Code, Dept_Name) VALUES ('D101', 'Software Engineering');
INSERT INTO Department_master (Dept_Code, Dept_Name) VALUES ('D102', 'Human Resources');
INSERT INTO Department_master (Dept_Code, Dept_Name) VALUES ('D103', 'Product Management');
INSERT INTO Department_master (Dept_Code, Dept_Name) VALUES ('D104', 'Corporate Finance');
INSERT INTO Department_master (Dept_Code, Dept_Name) VALUES ('D105', 'Digital Marketing');
INSERT INTO Department_master (Dept_Code, Dept_Name) VALUES ('D106', 'Quality Assurance');
INSERT INTO Department_master (Dept_Code, Dept_Name) VALUES ('D107', 'Supply Chain & Logistics');
INSERT INTO Department_master (Dept_Code, Dept_Name) VALUES ('D108', 'Legal & Compliance');
INSERT INTO Department_master (Dept_Code, Dept_Name) VALUES ('D109', 'Customer Success');
INSERT INTO Department_master (Dept_Code, Dept_Name) VALUES ('D110', 'Business Development');

SELECT * FROM department_master;
TRUNCATE TABLE department_master;

-- Insert Employee 

INSERT INTO Employee_master (EmpCode, Emp_Name, Dept_Id, Emp_Address, DOB, Basic_Salary) 
VALUES ('E1001', 'Kavya Kapoor', 'D103', '88 Connaught Place, Delhi', TO_DATE('1991-04-18', 'YYYY-MM-DD'), 58000.00);

INSERT INTO Employee_master (EmpCode, Emp_Name, Dept_Id, Emp_Address, DOB, Basic_Salary) 
VALUES ('E1002', 'Aditya Verma', 'D101', '14 Indiranagar, Bengaluru', TO_DATE('1989-10-05', 'YYYY-MM-DD'), 72000.00);

INSERT INTO Employee_master (EmpCode, Emp_Name, Dept_Id, Emp_Address, DOB, Basic_Salary) 
VALUES ('E1003', 'Meera Deshmukh', 'D105', '52 Marine Drive, Mumbai', TO_DATE('1993-02-14', 'YYYY-MM-DD'), 51000.00);

INSERT INTO Employee_master (EmpCode, Emp_Name, Dept_Id, Emp_Address, DOB, Basic_Salary) 
VALUES ('E1004', 'Siddharth Rao', 'D101', '29 Gachibowli, Hyderabad', TO_DATE('1987-08-30', 'YYYY-MM-DD'), 65000.00);

INSERT INTO Employee_master (EmpCode, Emp_Name, Dept_Id, Emp_Address, DOB, Basic_Salary) 
VALUES ('E1005', 'Riya Sen', 'D102', '73 Salt Lake, Kolkata', TO_DATE('1994-11-12', 'YYYY-MM-DD'), 46000.00);

INSERT INTO Employee_master (EmpCode, Emp_Name, Dept_Id, Emp_Address, DOB, Basic_Salary) 
VALUES ('E1006', 'Tanya Pillai', 'D104', '9 Navigation Road, Kochi', TO_DATE('1986-06-21', 'YYYY-MM-DD'), 69000.00);

INSERT INTO Employee_master (EmpCode, Emp_Name, Dept_Id, Emp_Address, DOB, Basic_Salary) 
VALUES ('E1007', 'Devansh Bansal', 'D107', '41 CG Road, Ahmedabad', TO_DATE('1992-01-28', 'YYYY-MM-DD'), 44000.00);

INSERT INTO Employee_master (EmpCode, Emp_Name, Dept_Id, Emp_Address, DOB, Basic_Salary) 
VALUES ('E1008', 'Ishaan Saxena', 'D106', '18 Viman Nagar, Pune', TO_DATE('1995-09-09', 'YYYY-MM-DD'), 61000.00);

INSERT INTO Employee_master (EmpCode, Emp_Name, Dept_Id, Emp_Address, DOB, Basic_Salary) 
VALUES ('E1009', 'Anushka Nambiar', 'D108', '64 OMR, Chennai', TO_DATE('1990-07-03', 'YYYY-MM-DD'), 53000.00);

INSERT INTO Employee_master (EmpCode, Emp_Name, Dept_Id, Emp_Address, DOB, Basic_Salary) 
VALUES ('E1010', 'Manav Bhatia', 'D109', '11 Malviya Nagar, Jaipur', TO_DATE('1988-12-15', 'YYYY-MM-DD'), 39500.00);

-- Create View containing Employee details along with Department Name

CREATE OR REPLACE VIEW EMP_DEPT_BASIC_VW AS
SELECT 
    e.EmpCode,
    e.Emp_Name,
    d.Dept_Name,
    e.Basic_Salary
FROM Employee_master e, department_master d
WHERE e.Dept_Id = d.Dept_Code;

SELECT * FROM emp_dept_basic_vw;


-- Query to find employees who do NOT belong to Department D102 or D105

SELECT EmpCode, Emp_Name, Dept_Id, Basic_Salary
FROM Employee_master

MINUS

SELECT EmpCode, Emp_Name, Dept_Id, Basic_Salary
FROM Employee_master
WHERE Dept_Id IN ('D102', 'D105');

-- B: PL/SQL BLOCK FOR SALARY SLIP REPORT

SET SERVEROUTPUT ON;
SET DEFINE ON;

DECLARE
    
    v_emp_code     VARCHAR2(50) := '&Enter_EmpCode'; 
    
    v_emp_name     Employee_master.Emp_Name%TYPE;
    v_dept_name    Department_master.Dept_Name%TYPE;
    v_basic_salary Employee_master.Basic_Salary%TYPE;
    
    v_hra          NUMBER(12, 2);
    v_da           NUMBER(12, 2);
    v_medical      NUMBER(12, 2);
    v_pf           NUMBER(12, 2);
    v_deductions   NUMBER(12, 2);
    v_total_salary NUMBER(12, 2);

BEGIN
    
    SELECT e.Emp_Name, d.Dept_Name, e.Basic_Salary
    INTO v_emp_name, v_dept_name, v_basic_salary
    FROM Employee_master e
    JOIN Department_master d ON e.Dept_Id = d.Dept_Code
    WHERE e.EmpCode = v_emp_code;

    v_hra        := v_basic_salary * 0.15; 
    v_da         := v_basic_salary * 0.30; 
    v_medical    := v_basic_salary * 0.01; 
    v_pf         := v_basic_salary * 0.10; 
    v_deductions := v_pf;                  
    
    v_total_salary := (v_basic_salary + v_da + v_hra + v_medical) - v_deductions;

    DBMS_OUTPUT.PUT_LINE('===================================================');
    DBMS_OUTPUT.PUT_LINE('          Salary Slip for the month March 2012');
    DBMS_OUTPUT.PUT_LINE('===================================================');
    DBMS_OUTPUT.PUT_LINE('Employee Code:  ' || v_emp_code);
    DBMS_OUTPUT.PUT_LINE('Employee Name:  ' || v_emp_name);
    DBMS_OUTPUT.PUT_LINE('Department Name:' || v_dept_name);
    DBMS_OUTPUT.PUT_LINE('___________________________________________________');
    DBMS_OUTPUT.PUT_LINE('Basic Salary: ' || TO_CHAR(v_basic_salary, '999,999,990.00'));
    DBMS_OUTPUT.PUT_LINE('DA (30%):     ' || TO_CHAR(v_da, '999,999,990.00'));
    DBMS_OUTPUT.PUT_LINE('HRA (15%):    ' || TO_CHAR(v_hra, '999,999,990.00'));
    DBMS_OUTPUT.PUT_LINE('Medical (1%): ' || TO_CHAR(v_medical, '999,999,990.00'));
    DBMS_OUTPUT.PUT_LINE('P.F. (10%):   ' || TO_CHAR(v_pf, '999,999,990.00'));
    DBMS_OUTPUT.PUT_LINE('___________________________________________________');
    DBMS_OUTPUT.PUT_LINE('Deductions:   ' || TO_CHAR(v_deductions, '999,999,990.00'));
    DBMS_OUTPUT.PUT_LINE('Total Salary: ' || TO_CHAR(v_total_salary, '999,999,990.00'));
    DBMS_OUTPUT.PUT_LINE('===================================================');

EXCEPTION
    WHEN NO_DATA_FOUND THEN
        DBMS_OUTPUT.PUT_LINE('Error: Employee with Code "' || v_emp_code || '" does not exist.');
    WHEN OTHERS THEN
        DBMS_OUTPUT.PUT_LINE('An unexpected error occurred: ' || SQLERRM);
END;
/