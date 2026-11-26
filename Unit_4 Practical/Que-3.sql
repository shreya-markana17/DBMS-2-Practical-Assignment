SET SERVEROUTPUT ON;

CREATE OR REPLACE FUNCTION SQUARE_NUM
(
    p_num NUMBER
)
RETURN NUMBER
IS
BEGIN
    RETURN p_num * p_num;
END;
/

DECLARE
    v_num NUMBER := &NUM;
    v_result NUMBER;
BEGIN
    v_result := SQUARE_NUM(v_num);

    DBMS_OUTPUT.PUT_LINE('Number: ' || v_num);
    DBMS_OUTPUT.PUT_LINE('Square: ' || v_result);
END;
/