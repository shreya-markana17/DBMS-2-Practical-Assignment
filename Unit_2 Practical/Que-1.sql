SET SERVEROUTPUT ON;

BEGIN
    UPDATE STAFF
    SET BasicPay = BasicPay * 1.10
    WHERE Dno = 10;

    IF SQL%ROWCOUNT > 0 THEN
        DBMS_OUTPUT.PUT_LINE(SQL%ROWCOUNT || ' staff member(s) found.');
        DBMS_OUTPUT.PUT_LINE('Basic pay increased by 10%.');
    ELSE
        DBMS_OUTPUT.PUT_LINE('No staff members found in department 10.');
    END IF;
END;
/