CREATE DATABASE `U1 - P1`
USE `U1 - P1` ;

-- 1. Create CUST Table
CREATE TABLE CUST (
    Custno INT PRIMARY KEY,
    Custname VARCHAR(50) NOT NULL,
    Addln1 VARCHAR(100),
    Addln2 VARCHAR(100),
    City VARCHAR(50) NOT NULL,
    State VARCHAR(50) NOT NULL,
    Phone VARCHAR(15)
);

-- 2. Create ITEM Table (including requested 'colour' column)
CREATE TABLE ITEM (
    Itemno INT PRIMARY KEY,
    Itemname VARCHAR(50) NOT NULL,
    Itemprice DECIMAL(10, 2) CHECK (Itemprice >= 0),
    Qty_On_Hand INT CHECK (Qty_On_Hand >= 0),
    colour VARCHAR(20)
);

-- 3. Create INVOICE Table
CREATE TABLE INVOICE (
    Invno INT PRIMARY KEY,
    Invdate DATE NOT NULL,
    Custno INT NOT NULL,
    FOREIGN KEY (Custno) REFERENCES CUST(Custno) ON DELETE CASCADE
);

-- 4. Create INV_ITEM Table
CREATE TABLE INV_ITEM (
    Invno INT NOT NULL,
    Itemno INT NOT NULL,
    Qty_Used INT CHECK (Qty_Used > 0),
    PRIMARY KEY (Invno, Itemno),
    FOREIGN KEY (Invno) REFERENCES INVOICE(Invno) ON DELETE CASCADE,
    FOREIGN KEY (Itemno) REFERENCES ITEM(Itemno) ON DELETE CASCADE
);

-- Populate CUST (10 Records)
INSERT INTO CUST VALUES (101, 'Pranav Patel', '101 Ring Road', 'Lalbaug', 'Ahmedabad', 'Gujarat', '9876543210');
INSERT INTO CUST VALUES (102, 'Pooja Shah', '202 MG Road', 'Near Circle', 'Baroda', 'Gujarat', '9876543211');
INSERT INTO CUST VALUES (103, 'Priya Joshi', '303 Station Road', 'Lalbaug', 'Baroda', 'Gujarat', '9876543212');
INSERT INTO CUST VALUES (104, 'Parth Mehta', '404 CG Road', 'Navrangpura', 'Ahmedabad', 'Gujarat', '9876543213');
INSERT INTO CUST VALUES (105, 'Ramesh Kumar', '505 Link Road', 'Andheri', 'Mumbai', 'Maharashtra', '9876543214');
INSERT INTO CUST VALUES (106, 'Pankaj Sharma', '606 Park Street', 'Lalbaug', 'Ahmedabad', 'Gujarat', '9876543215');
INSERT INTO CUST VALUES (107, 'Suresh Verma', '707 Main Market', 'Sector 17', 'Chandigarh', 'Punjab', '9876543216');
INSERT INTO CUST VALUES (108, 'Payal Trivedi', '808 Club Road', 'Alkapuri', 'Baroda', 'Gujarat', '9876543217');
INSERT INTO CUST VALUES (109, 'Amit Roy', '909 Salt Lake', 'Block A', 'Kolkata', 'West Bengal', '9876543218');
INSERT INTO CUST VALUES (110, 'Prateek Desai', '110 SG Highway', 'Satellite', 'Ahmedabad', 'Gujarat', '9876543219');

-- Populate ITEM (10 Records)
INSERT INTO ITEM VALUES (201, 'Wireless Mouse', 250.00, 50, 'Black');
INSERT INTO ITEM VALUES (202, 'USB Keyboard', 450.00, 30, 'Black');
INSERT INTO ITEM VALUES (203, 'HDMI Cable', 150.00, 100, 'Blue');
INSERT INTO ITEM VALUES (204, 'Desk Lamp', 350.00, 20, 'White');
INSERT INTO ITEM VALUES (205, 'Gaming Headset', 499.00, 15, 'Red');
INSERT INTO ITEM VALUES (206, 'Pen Drive 32GB', 80.00, 60, 'Silver');
INSERT INTO ITEM VALUES (207, 'Mechanical Keyboard', 850.00, 10, 'RGB');
INSERT INTO ITEM VALUES (208, 'Mouse Pad', 120.00, 40, 'Black');
INSERT INTO ITEM VALUES (209, 'USB Hub', 300.00, 25, 'Grey');
INSERT INTO ITEM VALUES (210, 'Webcam 1080p', 650.00, 12, 'Black');

-- Populate INVOICE (10 Records)
INSERT INTO INVOICE VALUES (301, DATE '2026-01-10', 101);
INSERT INTO INVOICE VALUES (302, DATE '2026-01-12', 102);
INSERT INTO INVOICE VALUES (303, DATE '2026-01-15', 103);
INSERT INTO INVOICE VALUES (304, DATE '2026-01-18', 104);
INSERT INTO INVOICE VALUES (305, DATE '2026-01-20', 105);
INSERT INTO INVOICE VALUES (306, DATE '2026-02-01', 106);
INSERT INTO INVOICE VALUES (307, DATE '2026-02-05', 107);
INSERT INTO INVOICE VALUES (308, DATE '2026-02-10', 108);
INSERT INTO INVOICE VALUES (309, DATE '2026-02-14', 109);
INSERT INTO INVOICE VALUES (310, DATE '2026-02-20', 110);

-- Populate INV_ITEM (10 Records)
INSERT INTO INV_ITEM VALUES (301, 201, 2);
INSERT INTO INV_ITEM VALUES (301, 203, 1);
INSERT INTO INV_ITEM VALUES (302, 202, 1);
INSERT INTO INV_ITEM VALUES (303, 204, 3);
INSERT INTO INV_ITEM VALUES (304, 205, 1);
INSERT INTO INV_ITEM VALUES (305, 206, 5);
INSERT INTO INV_ITEM VALUES (306, 208, 2);
INSERT INTO INV_ITEM VALUES (307, 207, 1);
INSERT INTO INV_ITEM VALUES (308, 209, 4);
INSERT INTO INV_ITEM VALUES (310, 210, 1);

-- Display the column Item name and Price in sentence form using concatenation.

SELECT CONCAT("ITEM",Itemname, "HAS PRICE = ", Itemprice) AS SENTENCE FROM `item` ;

-- Find the total value of each item (item price * qty). 

SELECT Itemprice, Qty_On_Hand, Itemprice * Qty_On_Hand AS `TOTAL PRICE` FROM item ;

-- Display the list of customers belonging to “Gujarat” state.

SELECT Custname, State FROM cust WHERE State LIKE "Gujarat" ;

-- Display items with unit price between`100 and ` 500.

SELECT ITEMNAME, ITEMPRICE FROM item WHERE ITEMPRICE BETWEEN 100 AND 500 ;

-- Find the customers from “Lalbaug” city of Ahmedabad and Baroda.

SELECT CUSTNAME, CITY, ADDLN2 FROM CUST WHERE ADDLN2 LIKE "%Lalbaug%" AND (CITY="Ahmedabad" OR CITY="Baroda") ;

-- Find all the customers whose name starts with the letter ‘P’.

SELECT CUSTNAME FROM cust WHERE CUSTNAME LIKE "P%" ;

-- .Find the total, average, highest and lowest unit price of an item.

SELECT SUM(ITEMPRICE) AS TOTAL, AVG(ITEMPRICE) AS AVERAGE, MIN(ITEMPRICE) AS LOWEST, MAX(ITEMPRICE) AS HIGHEST FROM item ;
