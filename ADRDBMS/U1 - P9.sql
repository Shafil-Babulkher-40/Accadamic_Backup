-- Create Account Table
CREATE TABLE ACCOUNT (
    AC_N0 NUMBER(10) PRIMARY KEY,
    AC_NAME VARCHAR2(100) NOT NULL,
    ACT_TYPE CHAR(1) CHECK (act_type IN ('S', 'C'))
);

-- Create Transaction Table
CREATE TABLE Transaction (
    TRANS_ID NUMBER(10) PRIMARY KEY,
    AC_N0 NUMBER(10) REFERENCES Account(AC_N0),
    TRANS_DATE DATE NOT NULL,
    TRANS_TYPE CHAR(1) CHECK (TRANS_TYPE IN ('D', 'W')),
    TRANS_AMOUNT NUMBER(12,2) NOT NULL,
    BALANCE NUMBER(12,2) NOT NULL
);

-- INSERT INTO ACCOUNT

INSERT INTO ACCOUNT (AC_N0, AC_NAME, ACT_TYPE) VALUES (1001, 'Rahul Sharma', 'S');
INSERT INTO ACCOUNT (AC_N0, AC_NAME, ACT_TYPE) VALUES (1002, 'Priya Patel', 'S');
INSERT INTO ACCOUNT (AC_N0, AC_NAME, ACT_TYPE) VALUES (1003, 'Apex Tech Solutions', 'C');
INSERT INTO ACCOUNT (AC_N0, AC_NAME, ACT_TYPE) VALUES (1004, 'Amit Verma', 'S');
INSERT INTO ACCOUNT (AC_N0, AC_NAME, ACT_TYPE) VALUES (1005, 'Neha Gupta', 'S');
INSERT INTO ACCOUNT (AC_N0, AC_NAME, ACT_TYPE) VALUES (1006, 'Global Enterprises', 'C');
INSERT INTO ACCOUNT (AC_N0, AC_NAME, ACT_TYPE) VALUES (1007, 'Sanjay Singh', 'S');
INSERT INTO ACCOUNT (AC_N0, AC_NAME, ACT_TYPE) VALUES (1008, 'Ananya Roy', 'S');
INSERT INTO ACCOUNT (AC_N0, AC_NAME, ACT_TYPE) VALUES (1009, 'Vikas Mehta', 'C');
INSERT INTO ACCOUNT (AC_N0, AC_NAME, ACT_TYPE) VALUES (1010, 'Pooja Reddy', 'S');

COMMIT;

-- INSERT INTO TRANSAXTION

INSERT INTO TRANSACTION (TRANS_ID, AC_N0, TRANS_DATE, TRANS_TYPE, TRANS_AMOUNT, BALANCE)
VALUES (1, 1001, TO_DATE('12-JAN-2011 10:30:00', 'DD-MON-YYYY HH24:MI:SS'), 'W', 65000.00, 35000.00);

INSERT INTO TRANSACTION (TRANS_ID, AC_N0, TRANS_DATE, TRANS_TYPE, TRANS_AMOUNT, BALANCE)
VALUES (2, 1002, TO_DATE('18-JAN-2011 14:15:00', 'DD-MON-YYYY HH24:MI:SS'), 'W', 80000.00, 120000.00);

INSERT INTO TRANSACTION (TRANS_ID, AC_N0, TRANS_DATE, TRANS_TYPE, TRANS_AMOUNT, BALANCE)
VALUES (3, 1003, TO_DATE('15-JAN-2011 11:00:00', 'DD-MON-YYYY HH24:MI:SS'), 'W', 150000.00, 500000.00);

INSERT INTO TRANSACTION (TRANS_ID, AC_N0, TRANS_DATE, TRANS_TYPE, TRANS_AMOUNT, BALANCE)
VALUES (4, 1004, TO_DATE('14-JAN-2011 09:45:00', 'DD-MON-YYYY HH24:MI:SS'), 'W', 50000.00, 20000.00);

INSERT INTO TRANSACTION (TRANS_ID, AC_N0, TRANS_DATE, TRANS_TYPE, TRANS_AMOUNT, BALANCE)
VALUES (5, 1005, TO_DATE('11-JAN-2011 16:20:00', 'DD-MON-YYYY HH24:MI:SS'), 'D', 70000.00, 150000.00);

INSERT INTO TRANSACTION (TRANS_ID, AC_N0, TRANS_DATE, TRANS_TYPE, TRANS_AMOUNT, BALANCE)
VALUES (6, 1007, TO_DATE('25-JAN-2011 13:00:00', 'DD-MON-YYYY HH24:MI:SS'), 'W', 90000.00, 10000.00);

INSERT INTO TRANSACTION (TRANS_ID, AC_N0, TRANS_DATE, TRANS_TYPE, TRANS_AMOUNT, BALANCE)
VALUES (7, 1008, TO_DATE('05-JAN-2011 15:30:00', 'DD-MON-YYYY HH24:MI:SS'), 'W', 55000.00, 45000.00);

INSERT INTO TRANSACTION (TRANS_ID, AC_N0, TRANS_DATE, TRANS_TYPE, TRANS_AMOUNT, BALANCE)
VALUES (8, 1001, TO_DATE('22-JAN-2011 11:00:00', 'DD-MON-YYYY HH24:MI:SS'), 'D', 15000.00, 50000.00);

INSERT INTO TRANSACTION (TRANS_ID, AC_N0, TRANS_DATE, TRANS_TYPE, TRANS_AMOUNT, BALANCE)
VALUES (9, 1002, TO_DATE('01-FEB-2011 10:00:00', 'DD-MON-YYYY HH24:MI:SS'), 'W', 20000.00, 100000.00);

INSERT INTO TRANSACTION (TRANS_ID, AC_N0, TRANS_DATE, TRANS_TYPE, TRANS_AMOUNT, BALANCE)
VALUES (10, 1009, TO_DATE('10-FEB-2011 12:30:00', 'DD-MON-YYYY HH24:MI:SS'), 'D', 200000.00, 350000.00);

INSERT INTO TRANSACTION (TRANS_ID, AC_N0, TRANS_DATE, TRANS_TYPE, TRANS_AMOUNT, BALANCE)
VALUES (11, 1010, TO_DATE('20-JAN-2011 17:45:00', 'DD-MON-YYYY HH24:MI:SS'), 'W', 60000.00, 40000.00);

INSERT INTO TRANSACTION (TRANS_ID, AC_N0, TRANS_DATE, TRANS_TYPE, TRANS_AMOUNT, BALANCE)
VALUES (12, 1001, TO_DATE('10-JAN-2011 09:15:00', 'DD-MON-YYYY HH24:MI:SS'), 'W', 51000.00, 100000.00);

COMMIT;

-- Q1. Find out those saving transactions that took place between 10th January2011 20th January 2011 have withdrawn an amount greater than Rs. 50,000. 

SELECT t.*
FROM TRANSACTION t, ACCOUNT a
WHERE a.ac_n0 = t.ac_n0
AND a.act_type = 'S'
AND t.trans_type = 'W'
AND t.trans_amount > 50000
AND EXTRACT(year from t.trans_date) = 2011
AND EXTRACT(month from t.trans_date) = 1
AND EXTRACT(day from t.trans_date) BETWEEN 10 and 20 ;


-- Q2. Create a Sequence that can be used to enter new account number into the account Table.
CREATE SEQUENCE seq_ac_no
    START WITH 1051
    INCREMENT BY 1
    NOCACHE;

-- Add a new record into the Account table using the created sequence. 

INSERT INTO Account (ac_n0, ac_name, act_type)
VALUES (seq_ac_no.NEXTVAL, 'shafil babulkher', 'S');

COMMIT;

-- 1. Create a trigger not allowing insertion, deletion or updation on Saturday and before 8:00 AM & after 6:00 PM on the Account table. 

CREATE OR REPLACE TRIGGER trg_account_time_check
BEFORE INSERT OR UPDATE OR DELETE ON Account
BEGIN
   
    IF TO_CHAR(SYSDATE, 'DY', 'NLS_DATE_LANGUAGE=AMERICAN') = 'SAT' 
       OR TO_CHAR(SYSDATE, 'HH24:MI') < '08:00' 
       OR TO_CHAR(SYSDATE, 'HH24:MI') >= '18:00' THEN
       
        RAISE_APPLICATION_ERROR(
            -20001, 
            'Modifications to Account table are restricted on Saturdays and outside 8:00 AM - 6:00 PM.'
        );
    END IF;
END;
/

SELECT trigger_name, status
FROM user_triggers
WHERE trigger_name = 'TRG_ACCOUNT_TIME_CHECK';

-- 2. Create a package for the following : 

-- 2.1 Create a function to return the current balance for a given account number. 

CREATE OR REPLACE PACKAGE pkg_account_mgmt AS
    FUNCTION get_current_balance(p_ac_no IN Account.ac_n0%TYPE) 
    RETURN NUMBER;
END pkg_account_mgmt;
/


CREATE OR REPLACE PACKAGE BODY pkg_account_mgmt AS

    FUNCTION get_current_balance(p_ac_no IN Account.ac_n0%TYPE) 
    RETURN NUMBER IS
        v_balance NUMBER(12,2);
    BEGIN
        -- Fetch the latest balance recorded for the account
        SELECT balance 
        INTO v_balance
        FROM (
            SELECT balance 
            FROM Transaction 
            WHERE ac_n0 = p_ac_no 
            ORDER BY trans_date DESC, trans_id DESC
        )
        WHERE ROWNUM = 1;
        
        RETURN v_balance;
    EXCEPTION
        WHEN NO_DATA_FOUND THEN
            RETURN 0.00; -- Or handle error appropriately
        WHEN OTHERS THEN
            RAISE;
    END get_current_balance;

END pkg_account_mgmt;
/


SELECT pkg_account_mgmt.get_current_balance(1001) AS current_balance FROM DUAL;