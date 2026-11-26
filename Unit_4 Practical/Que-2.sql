SET SERVEROUTPUT ON;

CREATE OR REPLACE PROCEDURE SEARCH_STAFF
(
    p_sid IN NUMBER,
    p_name OUT VARCHAR2
)
IS
BEGIN
    SELECT SName
    INTO p_name
    FROM STAFF
    WHERE SID = p_sid;

EXCEPTION
    WHEN NO_DATA_FOUND THEN
        RAISE_APPLICATION_ERROR(-20001, 'Staff member not found.');
END;
/

DECLARE
    v_sid NUMBER := &SID;
    v_name VARCHAR2(50);
BEGIN
    SEARCH_STAFF(v_sid, v_name);

    DBMS_OUTPUT.PUT_LINE('Staff Name: ' || v_name);
END;
/