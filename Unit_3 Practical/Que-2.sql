SET SERVEROUTPUT ON;

CREATE TABLE STAFF_BACKUP AS
SELECT * FROM STAFF WHERE 1 = 2;

DECLARE
    v_dno NUMBER := &DNO;
    v_count NUMBER := 0;

    CURSOR staff_cursor IS
        SELECT *
        FROM STAFF
        WHERE Dno = v_dno;

    DEPT_NOT_AVAILABLE EXCEPTION;

BEGIN
    FOR staff_rec IN staff_cursor
    LOOP
        INSERT INTO STAFF_BACKUP
        VALUES (
            staff_rec.SID,
            staff_rec.SName,
            staff_rec.Dno,
            staff_rec.Dname,
            staff_rec.Gender,
            staff_rec.Age,
            staff_rec.BasicPay
        );

        v_count := v_count + 1;
    END LOOP;

    IF v_count = 0 THEN
        RAISE DEPT_NOT_AVAILABLE;
    ELSE
        COMMIT;
        DBMS_OUTPUT.PUT_LINE(v_count || ' staff record(s) inserted into STAFF_BACKUP.');
    END IF;

EXCEPTION
    WHEN DEPT_NOT_AVAILABLE THEN
        DBMS_OUTPUT.PUT_LINE('Error: Department is not available.');
END;
/