SET SERVEROUTPUT ON;

CREATE TABLE STAFF (
    SID NUMBER PRIMARY KEY,
    SName VARCHAR2(50),
    Dno NUMBER,
    Dname VARCHAR2(50),
    Gender CHAR(1),
    Age NUMBER,
    BasicPay NUMBER
);

INSERT INTO STAFF VALUES (1, 'Shreya', 10, 'Computer', 'F', 20, 30000);
INSERT INTO STAFF VALUES (2, 'Rahul', 20, 'HR', 'M', 25, 25000);
INSERT INTO STAFF VALUES (3, 'Priya', 10, 'Computer', 'F', 23, 28000);

COMMIT;

DECLARE
    v_sid NUMBER := &SID;
    v_name STAFF.SName%TYPE;
    v_basic STAFF.BasicPay%TYPE;
    v_hra NUMBER;
    v_da NUMBER;
    v_medical NUMBER := 500;
    v_pf NUMBER;
    v_gross NUMBER;
BEGIN
    SELECT SName, BasicPay
    INTO v_name, v_basic
    FROM STAFF
    WHERE SID = v_sid;

    v_hra := v_basic * 15 / 100;
    v_da := v_basic * 50 / 100;
    v_pf := v_basic * 10 / 100;

    v_gross := v_basic + v_da + v_hra + v_medical - v_pf;

    DBMS_OUTPUT.PUT_LINE('Staff Name: ' || v_name);
    DBMS_OUTPUT.PUT_LINE('Basic Pay: ' || v_basic);
    DBMS_OUTPUT.PUT_LINE('HRA: ' || v_hra);
    DBMS_OUTPUT.PUT_LINE('DA: ' || v_da);
    DBMS_OUTPUT.PUT_LINE('Medical: ' || v_medical);
    DBMS_OUTPUT.PUT_LINE('PF: ' || v_pf);
    DBMS_OUTPUT.PUT_LINE('Gross Pay: ' || v_gross);
END;
/