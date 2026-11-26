SET SERVEROUTPUT ON;

CREATE OR REPLACE PROCEDURE INCREASE_SALARY
(
    p_dno NUMBER,
    p_percent NUMBER
)
IS
BEGIN
    UPDATE STAFF
    SET BasicPay = BasicPay + (BasicPay * p_percent / 100)
    WHERE Dno = p_dno;

    DBMS_OUTPUT.PUT_LINE(SQL%ROWCOUNT || ' staff member(s) updated.');
END;
/

BEGIN
    INCREASE_SALARY(&DNO, &PERCENT);
END;
/