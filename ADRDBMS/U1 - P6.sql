CREATE DATABASE `U1 - P6`;
USE `U1 - P6`;

-- 1. Create PUBLISHER table

CREATE TABLE PUBLISHER (
    Publ_Id INT PRIMARY KEY,
    Publ_Name VARCHAR(100) NOT NULL,
    Contact_Person VARCHAR(100),
    Contact_Addr VARCHAR(255),
    Contact_Phone VARCHAR(15)
);

-- 2. Create CATEGORY table

CREATE TABLE CATEGORY (
    Cat_Id INT PRIMARY KEY,
    Cat_Details VARCHAR(100) NOT NULL,
    Max_Books INT NOT NULL CHECK (Max_Books > 0),
    Duration INT NOT NULL CHECK (Duration > 0) -- Duration in years
);

-- 3. Create BOOK_MASTER table

CREATE TABLE BOOK_MASTER (
    Book_Id INT PRIMARY KEY,
    BName VARCHAR(150) NOT NULL,
    Isbn_No VARCHAR(20) UNIQUE NOT NULL,
    Total_Copies INT NOT NULL CHECK (Total_Copies >= 0),
    Publ_Id INT NOT NULL,
    FOREIGN KEY (Publ_Id) REFERENCES PUBLISHER(Publ_Id)
);

-- 4. Create MEMBER table

CREATE TABLE MEMBER (
    Member_Id INT PRIMARY KEY,
    MName VARCHAR(100) NOT NULL,
    Cat_Id INT NOT NULL,
    Mem_Ship_Dt DATE NOT NULL,
    FOREIGN KEY (Cat_Id) REFERENCES CATEGORY(Cat_Id)
);

-- 5. Create ISSUE table

CREATE TABLE ISSUE (
    Issue_Id INT PRIMARY KEY,
    Member_Id INT NOT NULL,
    Book_Id INT NOT NULL,
    Issu_Ret CHAR(1) NOT NULL CHECK (Issu_Ret IN ('I', 'R')), -- 'I' for Issued, 'R' for Returned
    Issue_Ret_Dt DATE NOT NULL,
    FOREIGN KEY (Member_Id) REFERENCES MEMBER(Member_Id),
    FOREIGN KEY (Book_Id) REFERENCES BOOK_MASTER(Book_Id)
);

-- Add CHECK constraint to ISSUE table for Issu_Ret ('I' or 'R')

ALTER TABLE ISSUE ADD CONSTRAINT chk_issu_ret CHECK (Issu_Ret IN ('I', 'R'));

-- Add Member_Addr column to MEMBER table

ALTER TABLE MEMBER ADD COLUMN Member_Addr VARCHAR(255);

-- Create LIBRARY_USERS table with structure similar to MEMBER but no records

CREATE TABLE LIBRARY_USERS LIKE MEMBER;

-- DATA INSERTION 

-- Insert PUBLISHER data

INSERT INTO PUBLISHER (Publ_Id, Publ_Name, Contact_Person, Contact_Addr, Contact_Phone) VALUES
    (1, 'Pearson', 'John Doe', '123 Tech Way, NY', '555-0101'),
    (2, 'McGraw Hill', 'Jane Smith', '456 Edu Blvd, NY', '555-0102'),
    (3, 'O Reilly', 'Bill Gates', '789 Code Ave, CA', '555-0103'),
    (4, 'Pearson', 'Alice Johnson', '101 Academic St, MA', '555-0104'),
    (5, 'Oxford University Press', 'Robert Brown', '202 College Rd, UK', '555-0105'),
    (6, 'Wiley', 'Emily Davis', '303 River Rd, NJ', '555-0106'),
    (7, 'Springer', 'Michael Wilson', '404 Science Park, DE', '555-0107'),
    (8, 'Cambridge Press', 'Sarah Taylor', '505 Scholar Way, UK', '555-0108'),
    (9, 'Manning Publications', 'David Anderson', '606 Developer Ln, NY', '555-0109'),
    (10, 'Cengage Learning', 'Laura Thomas', '707 Campus Dr, OH', '555-0110');

-- Insert CATEGORY data 

INSERT INTO CATEGORY (Cat_Id, Cat_Details, Max_Books, Duration) VALUES
    (1, 'Student - Regular', 3, 1),
    (2, 'Student - Premium', 5, 2),
    (3, 'Faculty - Junior', 7, 3),
    (4, 'Faculty - Senior', 10, 5),
    (5, 'Research Scholar', 8, 4),
    (6, 'Alumni', 2, 1),
    (7, 'Staff', 5, 3),
    (8, 'Guest Lecturer', 3, 1),
    (9, 'Honorary Fellow', 12, 5),
    (10, 'Corporate Member', 15, 2);

-- Insert BOOK_MASTER data

INSERT INTO BOOK_MASTER (Book_Id, BName, Isbn_No, Total_Copies, Publ_Id) VALUES
    (101, 'DATA Structures and Algorithms', '978-0131103627', 2, 1), 
    (102, 'Database Systems & DATA Mining', '978-0133594140', 1, 1), 
    (103, 'Operating System Concepts', '978-1118063330', 3, 6),     
    (104, 'Introduction to DATA Science', '978-0262033848', 1, 4),  
    (105, 'Modern Physics', '978-0073512143', 5, 2),                 
    (106, 'Java Programming Basics', '978-0134685991', 2, 1),        
    (107, 'Big DATA Analytics', '978-1115552221', 2, 3),             
    (108, 'Computer Networks', '978-0132126953', 4, 1),              
    (109, 'Organic Chemistry', '978-0078021510', 0, 2),              
    (110, 'DATA Communications', '978-0073376226', 1, 2);            

-- Insert MEMBER data

INSERT INTO MEMBER (Member_Id, MName, Cat_Id, Mem_Ship_Dt, Member_Addr) VALUES
    (1, 'Amit Shah', 1, '2020-01-15', '12 MG Road, Mumbai'),
    (2, 'Priya Sharma', 2, '2021-03-10', '45 Park Street, Kolkata'),
    (3, 'Rahul Verma', 1, '2019-06-20', '88 Ring Road, Delhi'),
    (4, 'Neha Patel', 3, '2018-09-05', '15 CG Road, Ahmedabad'),
    (5, 'Sanjay Kumar', 4, '2015-11-12', '77 Station Road, Bangalore'),
    (6, 'Ananya Sen', 2, '2022-02-01', '34 Salt Lake, Kolkata'),
    (7, 'Vikram Singh', 5, '2021-08-19', '90 Civil Lines, Jaipur'),
    (8, 'Pooja Reddy', 1, '2023-01-10', '12 Jubilee Hills, Hyderabad'),
    (9, 'Rohan Mehta', 6, '2020-07-25', '56 Drive-In Road, Ahmedabad'),
    (10, 'Kavita Joshi', 3, '2017-04-14', '23 Mall Road, Shimla');

-- Insert ISSUE data

INSERT INTO ISSUE (Issue_Id, Member_Id, Book_Id, Issu_Ret, Issue_Ret_Dt) VALUES
    (1001, 1, 101, 'R', '2011-01-15'), 
    (1002, 2, 101, 'R', '2011-03-20'), 
    (1003, 3, 103, 'R', '2011-05-10'), 
    (1004, 4, 103, 'R', '2011-07-11'), 
    (1005, 5, 103, 'R', '2011-09-15'), 
    (1006, 6, 103, 'R', '2011-11-01'), 
    (1007, 1, 101, 'I', '2024-01-10'), 
    (1008, 2, 101, 'I', '2024-01-12'), 
    (1009, 3, 102, 'I', '2024-02-01'), 
    (1010, 4, 104, 'I', '2024-02-05'), 
    (1011, 5, 106, 'I', '2024-02-10'), 
    (1012, 7, 107, 'I', '2024-02-12'), 
    (1013, 8, 105, 'R', '2024-01-05'), 
    (1014, 9, 108, 'R', '2024-01-20'); 

-- Q1. Details about members who issued books containing 'DATA' in titles.

SELECT DISTINCT 
    MEMBER.Member_Id, 
    MEMBER.MName AS Member_Name, 
    MEMBER.Cat_Id, 
    MEMBER.Mem_Ship_Dt, 
    MEMBER.Member_Addr,
    BOOK_MASTER.BName AS Book_Name
FROM MEMBER, ISSUE, BOOK_MASTER
WHERE MEMBER.Member_Id = ISSUE.Member_Id
  AND ISSUE.Book_Id = BOOK_MASTER.Book_Id
  AND UPPER(BOOK_MASTER.BName) LIKE '%DATA%';
  
-- Q2. Display books issued at least three times in 2011.

SELECT 
    BOOK_MASTER.Book_Id, 
    BOOK_MASTER.BName, 
    COUNT(ISSUE.Issue_Id) AS Times_Issued_2011
FROM BOOK_MASTER, ISSUE
WHERE BOOK_MASTER.Book_Id = ISSUE.Book_Id
  AND YEAR(ISSUE.Issue_Ret_Dt) = 2011
GROUP BY BOOK_MASTER.Book_Id, BOOK_MASTER.BName
HAVING COUNT(ISSUE.Issue_Id) >= 3;

-- Q3. Display details of books currently issued that are published by "Pearson".

SELECT DISTINCT 
    BOOK_MASTER.Book_Id, 
    BOOK_MASTER.BName, 
    BOOK_MASTER.Isbn_No, 
    BOOK_MASTER.Total_Copies, 
    PUBLISHER.Publ_Name
FROM BOOK_MASTER, PUBLISHER, ISSUE
WHERE BOOK_MASTER.Publ_Id = PUBLISHER.Publ_Id
  AND BOOK_MASTER.Book_Id = ISSUE.Book_Id
  AND ISSUE.Issu_Ret = 'I' 
  AND PUBLISHER.Publ_Name = 'Pearson';

-- Q4. Display details of books whose all copies are issued.
SELECT 
    BOOK_MASTER.Book_Id, 
    BOOK_MASTER.BName, 
    BOOK_MASTER.Isbn_No, 
    BOOK_MASTER.Total_Copies,
    COUNT(ISSUE.Issue_Id) AS Currently_Issued_Copies
FROM BOOK_MASTER, ISSUE
WHERE BOOK_MASTER.Book_Id = ISSUE.Book_Id
  AND ISSUE.Issu_Ret = 'I'
GROUP BY BOOK_MASTER.Book_Id, BOOK_MASTER.BName, BOOK_MASTER.Isbn_No, BOOK_MASTER.Total_Copies
HAVING COUNT(ISSUE.Issue_Id) = BOOK_MASTER.Total_Copies;