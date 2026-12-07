DECLARE
    v_copy_id NUMBER := 101;
BEGIN

  
    UPDATE Copy
    SET Status = 'damaged',
        Condition = 'poor'
    WHERE CopyID = v_copy_id;

    IF SQL%ROWCOUNT = 0 THEN
        RAISE_APPLICATION_ERROR(
            -20003,
            'Return failed: copy was not found.'
        );
    END IF;

    COMMIT;

EXCEPTION
    WHEN OTHERS THEN
        ROLLBACK;
        RAISE;
END;
/DECLARE
    v_copy_id NUMBER;
BEGIN

    UPDATE Loan
    SET Return_Date = TRUNC(SYSDATE)
    WHERE LoanID = 5001
      AND Return_Date IS NULL
    RETURNING CopyID INTO v_copy_id;

    IF SQL%ROWCOUNT = 0 THEN
        RAISE_APPLICATION_ERROR(
            -20002,
            'Return failed: loan does not exist or was already returned.'
        );
    END IF;

    UPDATE Copy
    SET Status = 'damaged',
        Condition = 'poor'
    WHERE CopyID = v_copy_id;

    IF SQL%ROWCOUNT = 0 THEN
        RAISE_APPLICATION_ERROR(
            -20003,
            'Return failed: copy was not found.'
        );
    END IF;

    COMMIT;

EXCEPTION
    WHEN OTHERS THEN
        ROLLBACK;
        RAISE;
END;
/
