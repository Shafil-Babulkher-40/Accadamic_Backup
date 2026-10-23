
-- Table: Book_catalog

CREATE TABLE Book_catalog (
    book_code       NUMBER PRIMARY KEY,
    title           VARCHAR2(150) NOT NULL,
    Publisher_Name  VARCHAR2(100),
    Category_Name   VARCHAR2(50),
    yr_of_release   NUMBER(4),
    total_copies    NUMBER NOT NULL CHECK (total_copies >= 0)
);

-- Table: Member

CREATE TABLE Member (
    member_code     NUMBER PRIMARY KEY,
    member_name     VARCHAR2(100) NOT NULL,
    mem_ship_dt     DATE NOT NULL
);

-- Table: Issue

CREATE TABLE Issue (
    Issue_id        NUMBER PRIMARY KEY,
    member_code     NUMBER NOT NULL,
    book_code       NUMBER NOT NULL,
    issu_ret        VARCHAR2(1) NOT NULL,
    issue_date      DATE NOT NULL,
    issue_ret_dt    DATE NOT NULL,
    CONSTRAINT chk_issu_ret CHECK (issu_ret IN ('I', 'R')),
    CONSTRAINT fk_issue_member FOREIGN KEY (member_code) REFERENCES Member(member_code),
    CONSTRAINT fk_issue_book FOREIGN KEY (book_code) REFERENCES Book_catalog(book_code)
);

-- A. Insert Books

INSERT INTO Book_catalog VALUES (101, 'Database System Concepts', 'McGraw-Hill', 'Computer Science', 2019, 5);
INSERT INTO Book_catalog VALUES (102, 'Clean Code', 'Prentice Hall', 'Software Engineering', 2008, 3);
INSERT INTO Book_catalog VALUES (103, 'The Pragmatic Programmer', 'Addison-Wesley', 'Software Engineering', 2019, 4);
INSERT INTO Book_catalog VALUES (104, 'Introduction to Algorithms', 'MIT Press', 'Computer Science', 2009, 2);
INSERT INTO Book_catalog VALUES (105, 'Design Patterns', 'Addison-Wesley', 'Software Engineering', 1994, 3);

-- B. Insert Members (Mix of recent registrations and older ones)

INSERT INTO Member VALUES (1, 'Alice Smith', SYSDATE - 10);
INSERT INTO Member VALUES (2, 'Bob Johnson', SYSDATE - 25);
INSERT INTO Member VALUES (3, 'Charlie Brown', SYSDATE - 45);
INSERT INTO Member VALUES (4, 'Diana Prince', SYSDATE - 70);
INSERT INTO Member VALUES (5, 'Evan Wright', SYSDATE - 80);
INSERT INTO Member VALUES (6, 'Fiona Gallagher', SYSDATE - 120);
INSERT INTO Member VALUES (7, 'George Clark', SYSDATE - 200);
INSERT INTO Member VALUES (8, 'Hannah Abbott', SYSDATE - 365);
INSERT INTO Member VALUES (9, 'Ian Malcolm', SYSDATE - 400);
INSERT INTO Member VALUES (10, 'Julia Roberts', SYSDATE - 500);

-- C. Insert Issue Records

INSERT INTO Issue VALUES (1001, 1, 101, 'I', SYSDATE - 30, SYSDATE - 5);  
INSERT INTO Issue VALUES (1002, 2, 102, 'I', SYSDATE - 20, SYSDATE - 2);  
INSERT INTO Issue VALUES (1003, 3, 103, 'I', SYSDATE - 15, SYSDATE - 1);  
INSERT INTO Issue VALUES (1004, 4, 101, 'I', SYSDATE - 5,  SYSDATE + 10); 
INSERT INTO Issue VALUES (1005, 5, 104, 'I', SYSDATE - 2,  SYSDATE + 12); 
INSERT INTO Issue VALUES (1006, 6, 101, 'R', SYSDATE - 40, SYSDATE - 10); 
INSERT INTO Issue VALUES (1007, 7, 102, 'R', SYSDATE - 50, SYSDATE - 20); 
INSERT INTO Issue VALUES (1008, 8, 105, 'I', SYSDATE - 10, SYSDATE + 5);  
INSERT INTO Issue VALUES (1009, 9, 103, 'R', SYSDATE - 60, SYSDATE - 30); 
INSERT INTO Issue VALUES (1010, 10, 104, 'I', SYSDATE - 1, SYSDATE + 14); 

COMMIT;

-- changed data

-- A. Insert Books

INSERT INTO Book_catalog VALUES (101, 'Introduction to Algorithms', 'MIT Press', 'Computer Science', 2009, 4);
INSERT INTO Book_catalog VALUES (102, 'Design Patterns', 'Addison-Wesley', 'Software Engineering', 1994, 2);
INSERT INTO Book_catalog VALUES (103, 'Database System Concepts', 'McGraw-Hill', 'Computer Science', 2019, 5);
INSERT INTO Book_catalog VALUES (104, 'The Pragmatic Programmer', 'Addison-Wesley', 'Software Engineering', 2019, 3);
INSERT INTO Book_catalog VALUES (105, 'Clean Code', 'Prentice Hall', 'Software Engineering', 2008, 3);

-- B. Insert Members

INSERT INTO Member VALUES (1, 'Liam Vance', SYSDATE - 15);
INSERT INTO Member VALUES (2, 'Sophia Martinez', SYSDATE - 30);
INSERT INTO Member VALUES (3, 'Ethan Hawke', SYSDATE - 50);
INSERT INTO Member VALUES (4, 'Maya Lin', SYSDATE - 65);
INSERT INTO Member VALUES (5, 'Noah Miller', SYSDATE - 90);
INSERT INTO Member VALUES (6, 'Olivia Chen', SYSDATE - 110);
INSERT INTO Member VALUES (7, 'Lucas Scott', SYSDATE - 180);
INSERT INTO Member VALUES (8, 'Ava Gardner', SYSDATE - 250);
INSERT INTO Member VALUES (9, 'Mason Reed', SYSDATE - 380);
INSERT INTO Member VALUES (10, 'Isla Fisher', SYSDATE - 450);

-- C. Insert Issue Records

INSERT INTO Issue VALUES (1001, 1, 103, 'I', SYSDATE - 25, SYSDATE - 3);
INSERT INTO Issue VALUES (1002, 2, 105, 'I', SYSDATE - 18, SYSDATE - 1);
INSERT INTO Issue VALUES (1003, 3, 104, 'R', SYSDATE - 40, SYSDATE - 15);
INSERT INTO Issue VALUES (1004, 4, 101, 'I', SYSDATE - 6, SYSDATE + 8);
INSERT INTO Issue VALUES (1005, 5, 102, 'I', SYSDATE - 3, SYSDATE + 11);
INSERT INTO Issue VALUES (1006, 6, 103, 'R', SYSDATE - 55, SYSDATE - 25);
INSERT INTO Issue VALUES (1007, 7, 105, 'I', SYSDATE - 12, SYSDATE + 2);
INSERT INTO Issue VALUES (1008, 8, 104, 'I', SYSDATE - 8, SYSDATE + 6);
INSERT INTO Issue VALUES (1009, 9, 101, 'R', SYSDATE - 70, SYSDATE - 35);
INSERT INTO Issue VALUES (1010, 10, 102, 'I', SYSDATE - 2, SYSDATE + 13);

-- Query A.1: Find book details currently issued ('I') that have crossed return date (Overdue)

SELECT 
    b.book_code,
    b.title,
    b.Publisher_Name,
    b.Category_Name,
    m.member_code,
    m.member_name,
    i.issue_date,
    i.issue_ret_dt AS expected_return_date,
    TRUNC(SYSDATE - i.issue_ret_dt) AS days_overdue
FROM Issue i
JOIN Book_catalog b ON i.book_code = b.book_code
JOIN Member m ON i.member_code = m.member_code
WHERE i.issu_ret = 'I'
  AND i.issue_ret_dt < SYSDATE;

-- Query A.2: How many members registered in the last three months + display details

-- Part 1: Member Count

SELECT COUNT(*) AS total_recent_members
FROM Member
WHERE mem_ship_dt >= ADD_MONTHS(SYSDATE, -3);

-- Part 2: Member Details

SELECT member_code, member_name, mem_ship_dt
FROM Member
WHERE mem_ship_dt >= ADD_MONTHS(SYSDATE, -3)
ORDER BY mem_ship_dt DESC;

-- B.1: FUNCTION - Available Copies for Issue

CREATE OR REPLACE FUNCTION get_available_copies (
    p_book_code IN NUMBER
) RETURN NUMBER IS
    v_total_copies   NUMBER := 0;
    v_issued_copies  NUMBER := 0;
    v_available      NUMBER := 0;
BEGIN
    
    SELECT NVL(total_copies, 0)
    INTO v_total_copies
    FROM Book_catalog
    WHERE book_code = p_book_code;

    SELECT COUNT(*)
    INTO v_issued_copies
    FROM Issue
    WHERE book_code = p_book_code
      AND issu_ret = 'I';

    v_available := v_total_copies - v_issued_copies;
    RETURN v_available;

EXCEPTION
    WHEN NO_DATA_FOUND THEN
        RETURN -1; 
    WHEN OTHERS THEN
        RETURN 0;
END;
/

-- Testing Function B.1:
SELECT 
    book_code, 
    title, 
    total_copies, 
    get_available_copies(book_code) AS available_copies
FROM Book_catalog;

-- B.2: PACKAGE - Book Operations

CREATE OR REPLACE PACKAGE book_ops_pkg AS
    FUNCTION get_book_title (p_book_code IN NUMBER) RETURN VARCHAR2;
END book_ops_pkg;
/

CREATE OR REPLACE PACKAGE BODY book_ops_pkg AS
    FUNCTION get_book_title (p_book_code IN NUMBER) RETURN VARCHAR2 IS
        v_title Book_catalog.title%TYPE;
    BEGIN
        SELECT title
        INTO v_title
        FROM Book_catalog
        WHERE book_code = p_book_code;
        
        RETURN v_title;
    EXCEPTION
        WHEN NO_DATA_FOUND THEN
            RETURN 'Error: Book Code Not Found';
        WHEN OTHERS THEN
            RETURN 'Error: Unexpected Failure';
    END get_book_title;
END book_ops_pkg;
/

-- Testing Package Function B.2:
SELECT 
    101 AS test_code, 
    book_ops_pkg.get_book_title(101) AS book_title 
FROM DUAL;

SELECT 
    999 AS test_code, 
    book_ops_pkg.get_book_title(999) AS book_title 
FROM DUAL;