--Checkout and return operations for library system
BEGIN;
do $$
DECLARE
  v_days INT;

--member 7 checks out copy 2 (The Hobbit) and it was handled by employee 2.
--due date will be calculated based on membership type
BEGIN
  SELECT mt.Loan_Days
      INTO v_days
      FROM Member m
      JOIN Membership_Type mt ON m.TypeID = mt.TypeID
    WHERE m.memberID = 7;

  INSERT INTO Loan (loanID, loan_date, due_date, return_date, copyID, memberID, employeeID)
  VALUES (5007, current_date, current_date + v_days, NULL, 2, 7, 2);
END;
$$;
COMMIT;

-- A return where copy 1 comes back damages. Both changes happen together
BEGIN;
UPDATE Loan
    SET Return_date = current_date
  WHERE copyID = 1
    AND Return_date IS NULL;

UPDATE Copy
    SET Status = 'damaged', condition = 'poor'
  WHERE CopyID = 1;
COMMIT;