-- create database

CREATE DATABASE `u1 - p3` ;
USE `u1 - p3`


-- create tables 

-- 1. HOSTEL Table
CREATE TABLE HOSTEL (
    Hno INT PRIMARY KEY,
    Hname VARCHAR(50) NOT NULL,
    Haddress VARCHAR(100) NOT NULL,
    Total_Capacity INT NOT NULL,
    Warden_Nm VARCHAR(50) NOT NULL
);

-- 2. ROOM Table
CREATE TABLE ROOM (
    Hno INT,
    Rno INT,
    Rtype VARCHAR(20) CHECK (Rtype IN ('ac', 'non ac')),
    Location VARCHAR(50),
    No_Of_Students INT,
    Status VARCHAR(20) CHECK (Status IN ('occupied', 'vacant')),
    PRIMARY KEY (Hno, Rno),
    FOREIGN KEY (Hno) REFERENCES HOSTEL(Hno)
);

-- 3. CHARGES Table
CREATE TABLE CHARGES (
    Hno INT,
    Rtype VARCHAR(20) CHECK (Rtype IN ('ac', 'non ac')),
    Charges INT NOT NULL,
    PRIMARY KEY (Hno, Rtype),
    FOREIGN KEY (Hno) REFERENCES HOSTEL(Hno)
);

-- 4. STUDENT Table
CREATE TABLE STUDENT (
    Sid INT PRIMARY KEY,
    Sname VARCHAR(50) NOT NULL,
    Saddr VARCHAR(100),
    Faculty VARCHAR(50),
    Dept VARCHAR(50),
    Class VARCHAR(20),
    Hno INT,
    Rno INT,
    FOREIGN KEY (Hno, Rno) REFERENCES ROOM(Hno, Rno)
);

-- 5. FEES Table
CREATE TABLE FEES (
    Sid INT,
    Fdate DATE,
    Famount INT,
    FOREIGN KEY (Sid) REFERENCES STUDENT(Sid)
);

-- HOSTEL DATA
INSERT INTO HOSTEL VALUES (1, 'Chanakya Hostel', 'Navrangpura, Ahmedabad', 150, 'Dr. B. K. Acharya');
INSERT INTO HOSTEL VALUES (2, 'Vardhman Hostel', 'Ambawadi, Ahmedabad', 100, 'Prof. M. N. Raval');
INSERT INTO HOSTEL VALUES (3, 'Sabarmati Hostel', 'Ashram Road, Ahmedabad', 120, 'Dr. H. P. Dave');

-- CHARGES DATA
INSERT INTO CHARGES VALUES (1, 'ac', 45000);
INSERT INTO CHARGES VALUES (1, 'non ac', 25000);
INSERT INTO CHARGES VALUES (2, 'ac', 40000);
INSERT INTO CHARGES VALUES (3, 'non ac', 22000);

-- ROOM DATA
INSERT INTO ROOM VALUES (1, 101, 'ac', 'First Floor', 2, 'occupied');
INSERT INTO ROOM VALUES (1, 102, 'non ac', 'First Floor', 0, 'vacant');
INSERT INTO ROOM VALUES (2, 201, 'ac', 'Ground Floor', 2, 'occupied');
INSERT INTO ROOM VALUES (3, 301, 'non ac', 'Second Floor', 0, 'vacant');
INSERT INTO ROOM VALUES (3, 302, 'ac', 'Third Floor', 1, 'occupied');

-- STUDENT DATA
INSERT INTO STUDENT VALUES (501, 'Aarav Trivedi', 'Surat, Gujarat', 'Technology', 'Computer Science', 'B.Tech', 1, 101);
INSERT INTO STUDENT VALUES (502, 'Diya Parikh', 'Vadodara, Gujarat', 'Medical', 'Biochemistry', 'MBBS', 2, 201);
INSERT INTO STUDENT VALUES (503, 'Tanvi Joshi', 'Rajkot, Gujarat', 'Technology', 'Computer Science', 'M.Tech', 1, 101);
INSERT INTO STUDENT VALUES (504, 'Kabir Nair', 'Mumbai, Maharashtra', 'Arts', 'Economics', 'B.A.', 3, 302);
INSERT INTO STUDENT VALUES (505, 'Rohan Shah', 'Ahmedabad, Gujarat', 'Technology', 'Computer Science', 'B.Tech', 1, 101);
INSERT INTO STUDENT VALUES (506, 'Ananya Dave', 'Bhavnagar, Gujarat', 'Medical', 'Anatomy', 'MBBS', 2, 201);
INSERT INTO STUDENT VALUES (507, 'Karan Mehta', 'Jamnagar, Gujarat', 'Commerce', 'Accounting', 'B.Com', 3, 302);
INSERT INTO STUDENT VALUES (508, 'Priya Kulkarni', 'Pune, Maharashtra', 'Technology', 'Information Technology', 'B.Tech', 1, 101);
INSERT INTO STUDENT VALUES (509, 'Devansh Rao', 'Indore, Madhya Pradesh', 'Science', 'Physics', 'M.Sc', 2, 201);
INSERT INTO STUDENT VALUES (510, 'Ishita Sen', 'Kolkata, West Bengal', 'Arts', 'English Literature', 'M.A.', 3, 302);
INSERT INTO STUDENT VALUES (511, 'Yashwant Jadeja', 'Bhuj, Gujarat', 'Technology', 'Computer Science', 'B.Tech', 1, 101);
INSERT INTO STUDENT VALUES (512, 'Meera Pillai', 'Kochi, Kerala', 'Medical', 'Pediatrics', 'MD', 2, 201);
INSERT INTO STUDENT VALUES (513, 'Aditya Deshmukh', 'Nagpur, Maharashtra', 'Commerce', 'Finance', 'B.Com', 3, 302);
INSERT INTO STUDENT VALUES (514, 'Nisha Bhatt', 'Gandhinagar, Gujarat', 'Science', 'Mathematics', 'B.Sc', 1, 101);
INSERT INTO STUDENT VALUES (515, 'Siddharth Roy', 'Guwahati, Assam', 'Technology', 'Mechanical Engineering', 'B.Tech', 3, 302);
INSERT INTO STUDENT VALUES (516, 'Neha Vyas', 'Udaipur, Rajasthan', 'Medical', 'Pharmacology', 'B.Pharm', 2, 201);

-- FEES DATA
INSERT INTO FEES VALUES (501, '2011-11-14', 45000);
INSERT INTO FEES VALUES (502, '2011-11-25', 40000);
INSERT INTO FEES VALUES (503, '2012-04-10', 45000);

-- 1. Display the total number of rooms that are presently vacant.

SELECT COUNT(*) AS Total_Vacant_Rooms 
FROM ROOM 
WHERE Status = 'vacant';

-- Query 2: Display the number of students who are staying in ‘ac’ room for each hostel.

SELECT HOSTEL.Hname, COUNT(STUDENT.Sid) AS Total_Students
FROM HOSTEL, ROOM, STUDENT
WHERE HOSTEL.Hno = ROOM.Hno 
  AND ROOM.Hno = STUDENT.Hno 
  AND ROOM.Rno = STUDENT.Rno
  AND ROOM.Rtype = 'ac' 
  AND ROOM.Status = 'occupied'
GROUP BY HOSTEL.Hname;

-- Query 3: Display the warden’s name and hostel address of students of ‘Computer Science’ Department.

SELECT DISTINCT HOSTEL.Warden_Nm, HOSTEL.Haddress
FROM HOSTEL, STUDENT
WHERE HOSTEL.Hno = STUDENT.Hno 
  AND STUDENT.Dept = 'Computer Science';

-- Query 4: Display the hostel details where ‘ac’ or ‘non ac’ rooms are vacant.

SELECT DISTINCT HOSTEL.Hno, HOSTEL.Hname, HOSTEL.Haddress, HOSTEL.Total_Capacity, HOSTEL.Warden_Nm
FROM HOSTEL, ROOM
WHERE HOSTEL.Hno = ROOM.Hno
  AND (ROOM.Rtype = 'ac' OR ROOM.Rtype = 'non ac') 
  AND ROOM.Status = 'vacant';

-- Query 6: List details about students who are staying in the ‘ac’ rooms of “Chanakya Hostel”.

SELECT STUDENT.*
FROM STUDENT, HOSTEL, ROOM
WHERE STUDENT.Hno = HOSTEL.Hno
  AND STUDENT.Hno = ROOM.Hno 
  AND STUDENT.Rno = ROOM.Rno
  AND HOSTEL.Hname = 'Chanakya Hostel' 
  AND ROOM.Rtype = 'ac';

-- Query 7: Display the total number of students staying in each room type of each hostel.

SELECT HOSTEL.Hname, ROOM.Rtype, COUNT(STUDENT.Sid) AS Total_Students
FROM HOSTEL, ROOM, STUDENT
WHERE HOSTEL.Hno = ROOM.Hno 
  AND ROOM.Hno = STUDENT.Hno 
  AND ROOM.Rno = STUDENT.Rno
GROUP BY HOSTEL.Hname, ROOM.Rtype;

-- Query 8: Display details about students who have paid the fees in the month of November 2011.

SELECT STUDENT.*, FEES.Fdate, FEES.Famount
FROM STUDENT, FEES
WHERE STUDENT.Sid = FEES.Sid
  AND EXTRACT(MONTH FROM FEES.Fdate) = 11 
  AND EXTRACT(YEAR FROM FEES.Fdate) = 2011;