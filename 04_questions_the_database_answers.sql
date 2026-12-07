#Question 1 for the REQUIREMENT
SELECT
    b.Title, c.CopyID, c.Status, c.Condition
FROM Book b
JOIN Copy c
    ON b.BID = c.BID
LEFT JOIN Loan l
    ON c.CopyID = l.CopyID
    AND l.Return_date IS NULL
WHERE b.Title = :title
    AND c.Status = 'available'
    AND l.LoanID IS NULL;
###:title is a parameter that will be replaced with the title entered by the user.
    
#Question 2 for the REQUIREMENT
SELECT
    l.LoanID, l.Loan_date, l.Due_date, m.MID, m.Name AS Member_Name, c.CopyID, b.Title
FROM Loan l
JOIN Member m ON l.MID = m.MID
JOIN Copy c ON l.CopyID = c.CopyID
JOIN Book b ON c.BID = b.BID
WHERE l.Return_date IS NULL
  AND l.Due_date < CURRENT_DATE;
###Due_date < CURRENT_DATE checks that the return deadline has passed.
