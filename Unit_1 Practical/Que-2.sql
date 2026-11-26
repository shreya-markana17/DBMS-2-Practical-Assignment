SET SERVEROUTPUT ON;

CREATE TABLE STUDENT_MARKS (
    Stud_ID NUMBER PRIMARY KEY,
    Stud_Name VARCHAR2(50),
    M1 NUMBER,
    M2 NUMBER,
    M3 NUMBER,
    M4 NUMBER,
    M5 NUMBER,
    Total NUMBER,
    Percentage NUMBER,
    Grade CHAR(1)
);

INSERT INTO STUDENT_MARKS
(Stud_ID, Stud_Name, M1, M2, M3, M4, M5)
VALUES
(1, 'Shreya', 78, 85, 72, 90, 80);

COMMIT;

DECLARE
    v_id NUMBER := 1;
    v_total NUMBER;
    v_percentage NUMBER;
    v_grade CHAR(1);
    v_name VARCHAR2(50);
BEGIN
    SELECT Stud_Name, M1 + M2 + M3 + M4 + M5
    INTO v_name, v_total
    FROM STUDENT_MARKS
    WHERE Stud_ID = v_id;

    v_percentage := v_total / 5;

    IF v_percentage >= 90 THEN
        v_grade := 'A';
    ELSIF v_percentage >= 75 THEN
        v_grade := 'B';
    ELSIF v_percentage >= 60 THEN
        v_grade := 'C';
    ELSIF v_percentage >= 50 THEN
        v_grade := 'D';
    ELSE
        v_grade := 'F';
    END IF;

    UPDATE STUDENT_MARKS
    SET Total = v_total,
        Percentage = v_percentage,
        Grade = v_grade
    WHERE Stud_ID = v_id;

    DBMS_OUTPUT.PUT_LINE('Student Name: ' || v_name);
    DBMS_OUTPUT.PUT_LINE('Total: ' || v_total);
    DBMS_OUTPUT.PUT_LINE('Percentage: ' || v_percentage || '%');
    DBMS_OUTPUT.PUT_LINE('Grade: ' || v_grade);

    COMMIT;
END;
/