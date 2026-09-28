CREATE DATABASE `U1 - P7` ;
USE `U1 - P7` ;

CREATE TABLE APPLICANT (
    A_ID INT PRIMARY KEY,
    A_NAME VARCHAR(20) NOT NULL,
    A_ADDR VARCHAR(100) NOT NULL,
    A_BIRTH_DATE DATE NOT NULL
);

CREATE TABLE ENTRANCE_TEST (
    ET_ID INT PRIMARY KEY,
    ET_NAME VARCHAR(20) NOT NULL,
    MAX_SCORE INT NOT NULL CHECK(MAX_SCORE > 0),
    CUT_SCORE INT NOT NULL CHECK(CUT_SCORE > 0 AND CUT_SCORE < MAX_SCORE)
);

CREATE TABLE ETEST_CENTRE (
    ETC_ID INT PRIMARY KEY,
    LOCATION VARCHAR(20) NOT NULL,
    INCHARGE VARCHAR(20) NOT NULL,
	CAPACITY INT NOT NULL 
);

CREATE TABLE ETEST_DETAILS (
    A_ID INT NOT NULL,
    ET_ID INT NOT NULL,
    ETC_ID INT NOT NULL,
    ETEST_DATE DATE NOT NULL,
    SCORE INT NOT NULL,
    FOREIGN KEY (A_ID) REFERENCES APPLICANT(A_ID),
    FOREIGN KEY (ET_ID) REFERENCES ENTRANCE_TEST(ET_ID),
    FOREIGN KEY (ETC_ID) REFERENCES ETEST_CENTRE(ETC_ID)
);
+
ALTER TABLE ETEST_DETAILS DROP FOREIGN KEY ETEST_DETAILS_ibfk_4; 
ALTER TABLE APPLICANT MODIFY A_ID VARCHAR(10);
ALTER TABLE ETEST_DETAILS MODIFY A_ID VARCHAR(10);
UPDATE APPLICANT SET A_ID = CONCAT('A',A_ID) ;
UPDATE ETEST_DETAILS SET A_ID = CONCAT('A',A_ID) ;
ALTER TABLE etest_details ADD CONSTRAINT etest_details.ETEST_DATE CHECK(weekofday(etest_details.ETEST_DATE) != 1)
ALTER TABLE ETEST_DETAILS ADD FOREIGN KEY (A_ID) REFERENCES APPLICANT(A_ID);ALTER TABLE etest_details ADD CONSTRAINT CHECK(DAYOFWEEK(etest_details.ETEST_DATE) != 1) ;



-- INSERT INTO APPLICANT

INSERT INTO APPLICANT (A_ID, A_NAME, A_ADDR, A_BIRTH_DATE) VALUES
(1001, 'Jaydev', '12 Park Street, Mumbai', '1998-05-14'),
(1002, 'Aarav', '45 MG Road, Bangalore', '1999-01-22'),
(1003, 'Ananya', '89 GC Avenue, Kolkata', '1997-11-03'),
(1004, 'Vihaan', '12 North Ave, Delhi', '2000-03-19'),
(1005, 'Diya', '56 Hill Road, Mumbai', '1998-08-30'),
(1006, 'Aditya', '78 Ring Road, Pune', '1999-07-11'),
(1007, 'Ishaan', '34 Civil Lines, Jaipur', '1997-04-25'),
(1008, 'Meera', '90 Lake Road, Kolkata', '2000-12-05'),
(1009, 'Rohan', '23 Main St, Mumbai', '1998-09-17'),
(1010, 'Sanya', '67 Park Lane, Chennai', '1999-02-14'),
(1011, 'Kavya', '11 Brigade Rd, Bangalore', '1997-06-21'),
(1012, 'Kabir', '88 Ridge Rd, Delhi', '2000-10-10');

-- INSERT INTO ENTRANCE_TEST

INSERT INTO ENTRANCE_TEST (ET_ID, ET_NAME, MAX_SCORE, CUT_SCORE) VALUES
(201, 'Oracle Fundamentals', 100, 50),
(202, 'Java Standard Ed', 100, 60),
(203, 'Python Basics', 100, 40),
(204, 'Data Structures', 100, 55),
(205, 'Web Development', 100, 50),
(206, 'Cloud Computing', 100, 65),
(207, 'Cyber Security', 100, 60),
(208, 'DevOps Essentials', 100, 50),
(209, 'Machine Learning', 100, 70),
(210, 'Database Design', 100, 45);

-- INSERT INTO ETEST_CENTRE

INSERT INTO ETEST_CENTRE (ETC_ID, LOCATION, INCHARGE, CAPACITY) VALUES
(301, 'Mumbai', 'Rajesh Sharma', 150),
(302, 'Mumbai', 'Suresh Patel', 200),
(303, 'Delhi', 'Anita Verma', 120),
(304, 'Bangalore', 'Ramesh Kumar', 180),
(305, 'Kolkata', 'Sunita Roy', 110),
(306, 'Pune', 'Vikas Joshi', 130),
(307, 'Chennai', 'Lakshmi Narayan', 160),
(308, 'Jaipur', 'Mahesh Agarwal', 140),
(309, 'Ahmedabad', 'Pankaj Shah', 105),
(310, 'Hyderabad', 'Priya Reddy', 250); 

-- INSERT INTO ETEST_DETAILS

INSERT INTO ETEST_DETAILS (A_ID, ET_ID, ETC_ID, ETEST_DATE, SCORE) VALUES
(1001, 201, 301, '2011-11-02', 85),
(1005, 201, 301, '2011-11-03', 85),
(1009, 201, 302, '2011-11-04', 85),
(1002, 201, 301, '2011-11-01', 75),
(1002, 202, 302, '2011-11-02', 80),
(1002, 203, 303, '2011-11-03', 90),
(1002, 204, 304, '2011-11-04', 65),
(1002, 205, 305, '2011-11-05', 70),
(1002, 206, 306, '2011-11-06', 85),
(1002, 207, 307, '2011-11-07', 88),
(1002, 208, 308, '2011-11-08', 92),
(1002, 209, 309, '2011-11-09', 78),
(1002, 210, 301, '2011-11-10', 82),
(1003, 203, 302, '2011-11-05', 60),
(1004, 203, 303, '2011-11-06', 72),
(1006, 203, 304, '2011-11-07', 50),
(1007, 202, 301, '2011-11-08', 45),
(1008, 204, 302, '2011-11-09', 95),
(1010, 205, 301, '2011-11-10', 30),
(1003, 201, 309, '2011-11-02', 68),
(1004, 201, 309, '2011-11-03', 74),
(1005, 202, 309, '2011-11-04', 88),
(1006, 202, 309, '2011-11-05', 62),
(1007, 205, 309, '2011-11-11', 58),
(1011, 206, 309, '2011-11-12', 91);

-- Q1. Display the test center details where no tests will be conducted. 

SELECT * 
FROM etest_centre 
WHERE ETC_ID NOT IN 
(SELECT ETC_ID FROM etest_details GROUP BY ETC_ID) ;

-- Q2. Display the details about applicants who have the same score as that of “Jaydev” in “Oracle Fundamentals”.

SELECT APP.*, ET.ET_NAME,ETD.SCORE
FROM applicant AS APP, etest_details AS ETD, entrance_test AS ET 
WHERE APP.A_ID = ETD.A_ID AND
ET.ET_ID = ETD.ET_ID AND
ET.ET_NAME = 'Oracle Fundamentals' AND ETD.SCORE = (SELECT ETD.SCORE FROM applicant AS APP, etest_details AS ETD WHERE ETD.A_ID = APP.A_ID AND APP.A_NAME = 'Jaydev')
ORDER BY APP.A_ID ASC ;

-- Q3. Display the details of applicants who have appeared for all the tests. 

SELECT applicant.*
FROM applicant, etest_details
WHERE applicant.A_ID = etest_details.A_ID
GROUP BY applicant.A_ID
HAVING COUNT(etest_details.ET_ID) = (SELECT COUNT(*) FROM entrance_test)
ORDER BY applicant.A_ID ASC;

-- Q4. Display those tests where no applicant has failed.

SELECT entrance_test.*, MIN(etest_details.SCORE) AS MIN_SCORE, MAX(etest_details.SCORE) AS MAX_SCORE
FROM entrance_test, etest_details 
WHERE entrance_test.ET_ID = etest_details.ET_ID
AND entrance_test.CUT_SCORE <= etest_details.SCORE
GROUP BY entrance_test.ET_ID;

-- Q5. Display details of entrance test centers which had full attendance between 1stNovember and 15 November 2011. 

SELECT etest_centre.*, COUNT(etest_details.A_ID) AS APPEAR
FROM etest_details, etest_centre
WHERE etest_details.ETC_ID = etest_centre.ETC_ID 
AND MONTH(etest_details.ETEST_DATE) = '11'
AND DAY(etest_details.ETEST_DATE) BETWEEN '1' AND '15'
GROUP BY etest_centre.ETC_ID, etest_details.ETEST_DATE
HAVING COUNT(etest_details.A_ID) = etest_centre.CAPACITY ;

-- Q6. Display the details of those applicants who have scored more than the cut-off score in the tests they have appeared in. 

SELECT applicant.A_ID, applicant.A_NAME, entrance_test.ET_NAME, entrance_test.CUT_SCORE, etest_details.SCORE 
FROM applicant, entrance_test, etest_details 
WHERE etest_details.A_ID = applicant.A_ID 
AND etest_details.ET_ID = entrance_test.ET_ID
AND etest_details.SCORE > entrance_test.CUT_SCORE
ORDER BY applicant.A_ID;

-- Q7. Display the average and the maximum score, test wise of the tests conducted at Mumbai.

SELECT entrance_test.ET_NAME, AVG(etest_details.SCORE) AS `AVERAGE SCORE`, MAX(etest_details.SCORE) AS `MAXIMUM SCORE`, etest_centre.LOCATION
FROM etest_details,etest_centre,entrance_test
WHERE etest_centre.LOCATION = 'MUMBAI'
AND etest_details.ET_ID = entrance_test.ET_ID 
GROUP BY entrance_test.ET_ID;

-- Q8. Display the number of applicants who have appeared for each test, test center wise.

SELECT etest_centre.LOCATION, entrance_test.ET_NAME, COUNT(etest_details.A_ID) AS `N0_OF_STUDENTS`
FROM etest_details
JOIN entrance_test ON etest_details.ET_ID = entrance_test.ET_ID
JOIN etest_centre ON etest_centre.ETC_ID = etest_details.ETC_ID
GROUP BY entrance_test.ET_NAME, etest_centre.LOCATION
ORDER BY etest_centre.LOCATION ASC;