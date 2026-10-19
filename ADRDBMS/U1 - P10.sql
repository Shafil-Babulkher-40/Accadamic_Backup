
-- Table: Movie
CREATE TABLE Movie (
    movie_id         NUMBER PRIMARY KEY,
    movie_name       VARCHAR2(100) NOT NULL,
    date_of_release  DATE NOT NULL
);

-- Table: Screen

CREATE TABLE Screen (
    screen_id     VARCHAR2(10) PRIMARY KEY,
    location      VARCHAR2(10) NOT NULL,
    max_capacity  NUMBER NOT NULL,
    CONSTRAINT chk_screen_id CHECK (screen_id LIKE 'S%'),
    CONSTRAINT chk_screen_location CHECK (location IN ('FF', 'SF', 'TF')),
    CONSTRAINT chk_max_capacity CHECK (max_capacity > 0)
);

-- Table: Current 

CREATE TABLE Current_Screenings (
    movie_id        NUMBER,
    screen_id       VARCHAR2(10),
    date_of_arrival DATE NOT NULL,
    date_of_closure DATE NOT NULL,
    PRIMARY KEY (movie_id, screen_id, date_of_arrival),
    CONSTRAINT fk_current_movie FOREIGN KEY (movie_id) REFERENCES Movie(movie_id),
    CONSTRAINT fk_current_screen FOREIGN KEY (screen_id) REFERENCES Screen(screen_id),
    CONSTRAINT chk_arrival_closure CHECK (date_of_arrival < date_of_closure)
);

-- Table: Movie_Log 

CREATE TABLE Movie_Log (
    log_id      NUMBER GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    movie_id    NUMBER,
    movie_name  VARCHAR2(100),
    logged_date DATE
);


-- Inserting Movies
INSERT INTO Movie VALUES (101, 'Inception', TO_DATE('2010-07-16', 'YYYY-MM-DD'));
INSERT INTO Movie VALUES (102, 'Interstellar', TO_DATE('2014-11-07', 'YYYY-MM-DD'));
INSERT INTO Movie VALUES (103, 'Avatar', TO_DATE('2009-12-18', 'YYYY-MM-DD'));
INSERT INTO Movie VALUES (104, 'The Dark Knight', TO_DATE('2008-07-18', 'YYYY-MM-DD'));
INSERT INTO Movie VALUES (105, 'Titanic', TO_DATE('1997-12-19', 'YYYY-MM-DD'));
INSERT INTO Movie VALUES (106, 'Oppenheimer', TO_DATE('2023-07-21', 'YYYY-MM-DD'));
INSERT INTO Movie VALUES (107, 'Dune: Part Two', TO_DATE('2024-03-01', 'YYYY-MM-DD'));
INSERT INTO Movie VALUES (108, 'The Matrix', TO_DATE('1999-03-31', 'YYYY-MM-DD'));
INSERT INTO Movie VALUES (109, 'Gladiator', TO_DATE('2000-05-05', 'YYYY-MM-DD'));
INSERT INTO Movie VALUES (110, 'Avengers: Endgame', TO_DATE('2019-04-26', 'YYYY-MM-DD'));

-- Inserting Screens (screen_id starts with 'S', locations: FF, SF, TF)
INSERT INTO Screen VALUES ('S01', 'FF', 250);
INSERT INTO Screen VALUES ('S02', 'FF', 180);
INSERT INTO Screen VALUES ('S03', 'SF', 300);
INSERT INTO Screen VALUES ('S04', 'SF', 200);
INSERT INTO Screen VALUES ('S05', 'TF', 150);
INSERT INTO Screen VALUES ('S06', 'TF', 120);
INSERT INTO Screen VALUES ('S07', 'FF', 220);
INSERT INTO Screen VALUES ('S08', 'SF', 190);
INSERT INTO Screen VALUES ('S09', 'TF', 160);
INSERT INTO Screen VALUES ('S10', 'TF', 140);

-- Inserting Current Screenings (Historical and active screenings)
INSERT INTO Current_Screenings VALUES (101, 'S01', TO_DATE('2026-01-01', 'YYYY-MM-DD'), TO_DATE('2026-02-01', 'YYYY-MM-DD'));
INSERT INTO Current_Screenings VALUES (101, 'S02', TO_DATE('2026-02-02', 'YYYY-MM-DD'), TO_DATE('2026-03-01', 'YYYY-MM-DD'));
INSERT INTO Current_Screenings VALUES (101, 'S03', TO_DATE('2026-03-02', 'YYYY-MM-DD'), TO_DATE('2026-04-01', 'YYYY-MM-DD'));
INSERT INTO Current_Screenings VALUES (101, 'S04', TO_DATE('2026-04-02', 'YYYY-MM-DD'), TO_DATE('2026-05-01', 'YYYY-MM-DD'));

INSERT INTO Current_Screenings VALUES (102, 'S02', TO_DATE('2026-01-10', 'YYYY-MM-DD'), TO_DATE('2026-02-10', 'YYYY-MM-DD'));
INSERT INTO Current_Screenings VALUES (102, 'S05', TO_DATE('2026-02-11', 'YYYY-MM-DD'), TO_DATE('2026-03-15', 'YYYY-MM-DD'));
INSERT INTO Current_Screenings VALUES (102, 'S06', TO_DATE('2026-03-16', 'YYYY-MM-DD'), TO_DATE('2026-04-20', 'YYYY-MM-DD'));

INSERT INTO Current_Screenings VALUES (103, 'S01', TO_DATE('2026-02-05', 'YYYY-MM-DD'), TO_DATE('2026-03-05', 'YYYY-MM-DD'));
INSERT INTO Current_Screenings VALUES (103, 'S03', TO_DATE('2026-03-06', 'YYYY-MM-DD'), TO_DATE('2026-04-06', 'YYYY-MM-DD'));

-- Currently active screenings (SYSDATE falls between arrival and closure)
INSERT INTO Current_Screenings VALUES (106, 'S01', SYSDATE - 10, SYSDATE + 20);
INSERT INTO Current_Screenings VALUES (107, 'S03', SYSDATE - 5,  SYSDATE + 25);
INSERT INTO Current_Screenings VALUES (108, 'S05', SYSDATE - 2,  SYSDATE + 15);

COMMIT;

-- A.1: Find the top three movies which have the highest screened record 

SELECT movie_id, movie_name, screen_count
FROM (
    SELECT m.movie_id, m.movie_name, COUNT(c.screen_id) AS screen_count,
           DENSE_RANK() OVER (ORDER BY COUNT(c.screen_id) DESC) as rnk
    FROM Movie m
    JOIN Current_Screenings c ON m.movie_id = c.movie_id
    GROUP BY m.movie_id, m.movie_name
)
WHERE rnk <= 3;

-- A.2: Create a View displaying movie details along with current screen info
CREATE OR REPLACE VIEW V_CURRENTLY_SCREENED_MOVIES AS
SELECT 
    m.movie_id,
    m.movie_name,
    m.date_of_release,
    s.screen_id,
    s.location,
    s.max_capacity,
    c.date_of_arrival,
    c.date_of_closure
FROM Movie m
JOIN Current_Screenings c ON m.movie_id = c.movie_id
JOIN Screen s ON c.screen_id = s.screen_id
WHERE TRUNC(SYSDATE) BETWEEN TRUNC(c.date_of_arrival) AND TRUNC(c.date_of_closure);

-- Select query to verify the view:
SELECT * FROM V_CURRENTLY_SCREENED_MOVIES;


-- B.1: Trigger to log AFTER INSERT on Movie table
CREATE OR REPLACE TRIGGER trg_movie_after_insert
AFTER INSERT ON Movie
FOR EACH ROW
BEGIN
    INSERT INTO Movie_Log (movie_id, movie_name, logged_date)
    VALUES (:NEW.movie_id, :NEW.movie_name, SYSDATE);
END;
/

-- CHECK TRIGGER
INSERT INTO Movie VALUES (99, 'Test2 Movie', TO_DATE('2026-10-13', 'YYYY-MM-DD'));

INSERT INTO Movie VALUES (111, 'Inception 2', TO_DATE('2026-12-25', 'YYYY-MM-DD'));
COMMIT;


SELECT * FROM Movie_Log;

-- B.2: Function to get current movie by Screen Code (with Custom Exception)
CREATE OR REPLACE FUNCTION GET_CURRENT_MOVIE_BY_SCREEN (
    p_screen_id IN Screen.screen_id%TYPE
) RETURN VARCHAR2 
IS
    v_movie_name Movie.movie_name%TYPE;
    v_screen_count NUMBER;
    
    -- User defined exceptions
    e_invalid_screen EXCEPTION;
    PRAGMA EXCEPTION_INIT(e_invalid_screen, -20001);
BEGIN
    -- Check if screen exists
    SELECT COUNT(*) 
    INTO v_screen_count 
    FROM Screen 
    WHERE screen_id = p_screen_id;

    IF v_screen_count = 0 THEN
        RAISE_APPLICATION_ERROR(-20001, 'Error: The Screen Code ' || p_screen_id || ' does not exist.');
    END IF;

    -- Fetch currently screened movie name
    SELECT m.movie_name
    INTO v_movie_name
    FROM Movie m
    JOIN Current_Screenings c ON m.movie_id = c.movie_id
    WHERE c.screen_id = p_screen_id
      AND TRUNC(SYSDATE) BETWEEN TRUNC(c.date_of_arrival) AND TRUNC(c.date_of_closure)
    AND ROWNUM = 1;

    RETURN v_movie_name;

EXCEPTION
    WHEN NO_DATA_FOUND THEN
        RETURN 'No movie is currently being screened on screen ' || p_screen_id;
    WHEN OTHERS THEN
        RAISE;
END;
/

-- Test B.2: Test Function with Valid Screen Code
SELECT GET_CURRENT_MOVIE_BY_SCREEN('S01') AS Current_Movie FROM DUAL;

SELECT * FROM MOVIE ;