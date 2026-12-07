DECLARE
    v_days NUMBER;
BEGIN
    SELECT mt.Loan_Days
      INTO v_days
      FROM Member m
      JOIN Membership_Type mt ON m.TypeID = mt.TypeID
     WHERE m.MID = 55;

    INSERT INTO Loan (LoanID, Loan_date, Due_date, Return_date, CopyID, MID, EID)
    VALUES (9001, TRUNC(SYSDATE), TRUNC(SYSDATE) + v_days, NULL, 101, 55, 12);

    UPDATE Copy
       SET Status = 'Checked Out'
     WHERE CopyID = 101;

    COMMIT;
END;
/

BEGIN
    UPDATE Loan
       SET Return_date = TRUNC(SYSDATE)
     WHERE CopyID = 101
       AND Return_date IS NULL;

    UPDATE Copy
       SET Status = 'Available'
     WHERE CopyID = 101;

    COMMIT;
END;
/
