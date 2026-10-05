CREATE DATABASE `U1 - P8` ;
USE `U1 - P8` ;

-- CREATE CUSTOMER

CREATE TABLE CUSTOMER (
    CUST_ID INT PRIMARY KEY, 
    CUST_NAME VARCHAR(20) NOT NULL, 
    CUST_ADDR VARCHAR(100) NOT NULL, 
    CUST_CITY VARCHAR(20) NOT NULL,
	EMAIL_ID VARCHAR(30) NOT NULL,
    CONTACT_N0 BIGINT NOT NULL UNIQUE
) ;

-- CREATE MAGAZINE

CREATE TABLE MAGAZINE (
    MAG_ID INT PRIMARY KEY,
    MAG_NAME VARCHAR(20) NOT NULL,
    UNIT_RATE INT NOT NULL,
    TYPE_OF_SUSCRIPTION SET('MONTHLY', 'WEEKLY', 'YEARLY','QUADRAIMESTER')
);

-- CREATE SUBSCRIPTION

CREATE TABLE SUBSCRIPTION (
    CUST_ID INT,
    MAG_ID INT,
    start_date DATE NOT NULL,
    end_date DATE NOT NULL, 
    FOREIGN KEY(CUST_ID) REFERENCES CUSTOMER(CUST_ID),
    FOREIGN KEY(MAG_ID) REFERENCES MAGAZINE(MAG_ID)    
) ;

-- INSERT INTO CUSTOMER

INSERT INTO CUSTOMER VALUES
(1, 'Aarav Shah', '12 Sector 11', 'Gandhinagar', 'aarav.shah@ex.com', 9876543201),
(2, 'Diya Patel', '45 Sector 21', 'Gandhinagar', 'diya.patel@ex.com', 9876543202),
(3, 'Kunal Mehta', '78 Sector 16', 'Gandhinagar', 'kunal.mehta@ex.com', 9876543203),
(4, 'Rhea Amin', '15 Sector 22', 'Gandhinagar', 'rhea.amin@ex.com', 9876543204),
(5, 'Dev Joshi', '90 Sector 28', 'Gandhinagar', 'dev.joshi@ex.com', 9876543205),
(6, 'Isha Rana', '33 Sector 7', 'Gandhinagar', 'isha.rana@ex.com', 9876543206),
(7, 'Kabir Sen', '56 Sector 30', 'Gandhinagar', 'kabir.sen@ex.com', 9876543207),
(8, 'Tanvi Roy', '22 Sector 4', 'Gandhinagar', 'tanvi.roy@ex.com', 9876543208),
(9, 'Yash Dave', '88 Sector 15', 'Gandhinagar', 'yash.dave@ex.com', 9876543209),
(10, 'Meera Vyas', '10 Sector 29', 'Gandhinagar', 'meera.vyas@ex.com', 9876543210),
(11, 'Rajiv Malhotra', '14 MG Road', 'Ahmedabad', 'rajiv.m@ex.com', 9876543211),
(12, 'Pooja Nair', '45 Marine Drive', 'Mumbai', 'pooja.n@ex.com', 9876543212),
(13, 'Amitabh Roy', '78 Park Street', 'Kolkata', 'amitabh.r@ex.com', 9876543213),
(14, 'Sneha Reddy', '22 Banjara Hills', 'Hyderabad', 'sneha.r@ex.com', 9876543214),
(15, 'Manoj Kumar', '90 Connaught Place', 'Delhi', 'manoj.k@ex.com', 9876543215);

-- INSERT INTO MAGAZINE

INSERT INTO MAGAZINE VALUES
(1, 'Outlook', 150, 'MONTHLY'),
(2, 'India Today', 120, 'WEEKLY'),
(3, 'Frontline', 200, 'MONTHLY'),
(4, 'Business Today', 180, 'YEARLY'),
(5, 'The Week', 100, 'WEEKLY'),
(6, 'Open', 130, 'MONTHLY'),
(7, 'Tehelka', 160, 'MONTHLY'),
(8, 'Dataquest', 250, 'QUADRAIMESTER'),
(9, 'Sportstar', 90, 'WEEKLY'),
(10, 'Filmfare', 110, 'MONTHLY'),
(11, 'Outlook Extra', 140, 'MONTHLY'),
(12, 'Overdrive', 220, 'MONTHLY'),
(13, 'Vogue', 300, 'MONTHLY'),
(14, 'GQ', 280, 'MONTHLY'),
(15, 'Femina', 150, 'MONTHLY');

-- INSERT INTO SUBSCRIPTION

INSERT INTO SUBSCRIPTION VALUES
(1, 1, '2010-09-15', '2011-09-15'),
(2, 1, '2010-10-01', '2011-10-01'),
(3, 1, '2010-10-15', '2011-10-15'),
(4, 1, '2010-11-01', '2011-11-01'),
(5, 2, '2010-11-15', '2011-11-15'),
(6, 3, '2010-12-01', '2011-12-01'),
(7, 4, '2010-12-15', '2011-12-15'),
(8, 5, '2011-01-01', '2012-01-01'),
(9, 6, '2011-01-15', '2012-01-15'),
(10, 7, '2011-01-25', '2012-01-25'),
(11, 1, '2009-05-10', '2010-05-10'),
(12, 2, '2009-08-15', '2010-08-15'),
(13, 3, '2012-03-01', '2013-03-01'),
(14, 4, '2012-06-15', '2013-06-15'),
(15, 5, '2012-10-10', '2013-10-10'),
(1, 1, '2026-09-05', '2027-09-05'),
(2, 1, '2026-09-10', '2027-09-10'),
(3, 2, '2026-09-12', '2027-09-12'),
(4, 2, '2026-09-15', '2027-09-15'),
(5, 3, '2026-09-20', '2027-09-20');

-- A) 1.Create a View that displays Customer name, Magazine name along with its rate which was Subscribed during 01-Sep2010 to 01-Feb-2011. 

CREATE VIEW CUST_DTL AS 
SELECT customer.CUST_ID, customer.CUST_NAME, magazine.MAG_NAME, magazine.UNIT_RATE, subscription.start_date, subscription.end_date
FROM customer, magazine, subscription
WHERE customer.CUST_ID = subscription.CUST_ID
AND magazine.MAG_ID = subscription.MAG_ID 
AND YEAR(subscription.start_date) BETWEEN 2010 AND 2011
AND MONTH(subscription.start_date) IN (1,2,9,10,11,12);

SELECT * FROM CUST_DTL ;

-- A) 2. Find the top three magazines having the highest sales during the last one month of time.

SELECT magazine.MAG_ID, magazine.MAG_NAME, COUNT(subscription.CUST_ID) AS TOTAL_SALES
FROM magazine, subscription
WHERE magazine.MAG_ID = subscription.MAG_ID
AND subscription.start_date >= DATE_SUB(CURRENT_DATE, INTERVAL 1 MONTH)
GROUP BY magazine.MAG_ID, magazine.MAG_NAME
ORDER BY TOTAL_SALES DESC
LIMIT 3;

-- B) 1. Create a function to return No. of customers in city Gandhinagar who have subscribed the Magazine ‘Outlook’ after August 2010. If no such customer exists, throw a user defined Exception with appropriate message. 

DELIMITER //

CREATE OR REPLACE FUNCTION Outlook_Count()
RETURNS INT

BEGIN
    -- Declaration section
    DECLARE CUST_COUNT INT ;

    -- Executable section (Logic)
    
    SELECT COUNT(customer.CUST_ID) 
    INTO CUST_COUNT
    FROM customer, magazine, subscription 
    WHERE customer.CUST_ID = subscription.CUST_ID 
    AND magazine.MAG_ID = subscription.MAG_ID
    AND magazine.MAG_NAME = 'Outlook'
    AND customer.CUST_CITY = 'Gandhinagar'
    AND MONTH(subscription.start_date) > '8'
    AND YEAR(subscription.start_date) > '2010' ;
    
    IF cust_count = 0 THEN
        SIGNAL SQLSTATE '45000'
        SET MESSAGE_TEXT = 'Error: No customers found in Gandhinagar who subscribed to Outlook after August 2010.';
    END IF;

    RETURN CUST_COUNT;
END //

DELIMITER ;

SELECT Outlook_Count() AS N0_OF_CUSTOMERS;

-- B) 2. Create a trigger that is fired after an INSERT statement is executed for the Customer Table. The trigger writes the new customer’s code, name and the sysdate in a table called Customer Log (create the table Customer Log) 

CREATE TABLE customer_log (
    LOG_ID INT AUTO_INCREMENT PRIMARY KEY,
    CUST_ID INT,
    CUST_NAME VARCHAR(100),
    LOG_DATE DATETIME
);

DELIMITER //

CREATE TRIGGER INSERT_TRIGGER
AFTER INSERT
ON customer
FOR EACH ROW
BEGIN
    -- Trigger body: SQL statements go here
    
    INSERT INTO customer_log(CUST_ID, CUST_NAME, LOG_DATE) 
    VALUES (NEW.CUST_ID, NEW.CUST_NAME, NOW()) ;
    
END //

DELIMITER ;

SHOW TRIGGERS;

INSERT INTO CUSTOMER VALUES
(20, 'Parth Vishwakarma', '15 Sector 1', 'Bhavnagar', 'parth.vishwakarma@gmail.com', 8569654125) ;

SELECT * FROM customer_log;