--Checkout and return operations for library system

--stored procedure to checkout a book
create or replace procedure checkout_book(
  p_loanid int,
  p_copyid int,
  p_memberid int,
  p_employeeid int,
  out p_status varchar(30))
language plpgsql as $$
declare
  v_days int;
begin
  -- look up how many days this member's memberships type allows for loans
  select mt.Loan_days into v_days
  from member m
  join membership_type mt on m.typeid = mt.typeid
  where m.memberid = p_memberid;
  begin
    insert into Loan(loanid, loan_date, due_date, return_date, copyID, memberID, employeeID)
    values(p_loanid, current_date, current_date + v_days, null, p_copyid, p_memberid, p_employeeid);
    p_status := 'Checked out';
  exception when others then
    p_status := 'Error';
  end;
end;
$$;

--member 7 checks out copy 2 and it was processed by employee 2
call checkout_book(5007, 2, 7, 2, null);

-- A return where copy 1 comes back damaged.
BEGIN;
UPDATE Loan
    SET Return_date = current_date
  WHERE CopyID = 1
    AND Return_date IS NULL;

UPDATE Copy
    SET Status = 'damaged', condition = 'poor'
  WHERE CopyID = 1;
COMMIT;