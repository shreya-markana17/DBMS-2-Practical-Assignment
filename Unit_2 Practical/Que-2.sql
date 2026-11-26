SET SERVEROUTPUT ON;

BEGIN
    FOR staff_rec IN
    (
        SELECT SName, BasicPay
        FROM STAFF
        ORDER BY BasicPay DESC
        FETCH FIRST 3 ROWS ONLY
    )
    LOOP
        DBMS_OUTPUT.PUT_LINE('Staff Name: ' || staff_rec.SName);
        DBMS_OUTPUT.PUT_LINE('Basic Pay: ' || staff_rec.BasicPay);
    END LOOP;
END;
/