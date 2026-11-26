SET SERVEROUTPUT ON;

DECLARE
    CURSOR staff_cursor(p_dno NUMBER) IS
        SELECT SName, BasicPay
        FROM STAFF
        WHERE Dno = p_dno;

    v_hra NUMBER;
    v_da NUMBER;
    v_pf NUMBER;
    v_gross NUMBER;
    v_total_gross NUMBER;
BEGIN
    FOR dept_rec IN (SELECT DISTINCT Dno FROM STAFF ORDER BY Dno)
    LOOP
        v_total_gross := 0;

        DBMS_OUTPUT.PUT_LINE('Department No: ' || dept_rec.Dno);

        FOR staff_rec IN staff_cursor(dept_rec.Dno)
        LOOP
            v_hra := staff_rec.BasicPay * 15 / 100;
            v_da := staff_rec.BasicPay * 50 / 100;
            v_pf := staff_rec.BasicPay * 10 / 100;

            v_gross := staff_rec.BasicPay + v_da + v_hra + 500 - v_pf;

            DBMS_OUTPUT.PUT_LINE(
                'Staff Name: ' || staff_rec.SName ||
                '  Basic Pay: ' || staff_rec.BasicPay
            );

            v_total_gross := v_total_gross + v_gross;
        END LOOP;

        DBMS_OUTPUT.PUT_LINE('Total Gross Pay: ' || v_total_gross);
        DBMS_OUTPUT.PUT_LINE('-------------------------');
    END LOOP;
END;
/