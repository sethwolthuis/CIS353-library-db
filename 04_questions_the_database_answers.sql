#Question 1 for the REQUIREMENT
SELECT b.Title, c.CopyID, c.Status, c.Condition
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
SELECT l.LoanID, l.Loan_date, l.Due_date, m.MID, m.Name AS Member_Name, c.CopyID, b.Title
FROM Loan l
JOIN Member m ON l.MID = m.MID
JOIN Copy c ON l.CopyID = c.CopyID
JOIN Book b ON c.BID = b.BID
WHERE l.Return_date IS NULL
  AND l.Due_date < CURRENT_DATE;
###Due_date < CURRENT_DATE checks that the return deadline has passed.

#Question 3
SELECT b.Title, c.CopyID, l.Loan_date, l.Due_date
FROM Member m
JOIN Loan l ON m.MID = l.MID
JOIN Copy c ON l.CopyID = c.CopyID
JOIN Book b ON c.BID = b.BID
WHERE m.MID = :member_id
  AND l.Return_date IS NULL;

#Question 4
SELECT e.EID, e.Name AS Employee_Name, COUNT(l.LoanID) AS Loans_This_Month
FROM Employee e
LEFT JOIN Loan l
  ON e.EID = l.EID
 AND l.Loan_date >= DATE_TRUNC('month', CURRENT_DATE)
 AND l.Loan_date < DATE_TRUNC('month', CURRENT_DATE) + INTERVAL '1 month'
GROUP BY e.EID, e.Name;

#Question 5
SELECT b.BID, b.Title, a.First_name, a.Last_name
FROM Genre g
JOIN Book_Genre bg ON g.GID = bg.GID
JOIN Book b ON bg.BID = b.BID
JOIN Book_Author ba ON b.BID = ba.BID
JOIN Author a ON ba.AuthorID = a.AuthorID
WHERE g.Name = :genre_name;

#Question 6
SELECT b.BID, b.Title, COUNT(c.CopyID) AS Copy_Count
FROM Author a
JOIN Book_Author ba ON a.AuthorID = ba.AuthorID
JOIN Book b ON ba.BID = b.BID
LEFT JOIN Copy c ON b.BID = c.BID
WHERE a.AuthorID = :author_id
GROUP BY b.BID, b.Title;

#Question 7
SELECT b.BID, b.Title
FROM Book b
JOIN Copy c ON b.BID = c.BID
LEFT JOIN Loan l ON c.CopyID = l.CopyID AND l.Return_date IS NULL
GROUP BY b.BID, b.Title
HAVING COUNT(c.CopyID) > 0
   AND SUM(CASE WHEN c.Status = 'available' AND l.LoanID IS NULL THEN 1 ELSE 0 END) = 0;

#Question 8
SELECT p.PID, p.Name AS Publisher_Name, COUNT(b.BID) AS Title_Count
FROM Publisher p
JOIN Book b ON p.PID = b.PID
GROUP BY p.PID, p.Name
ORDER BY Title_Count DESC;

#Question 9
SELECT b.BID, b.Title, COUNT(l.LoanID) AS Borrow_Count
FROM Book b
JOIN Copy c ON b.BID = c.BID
JOIN Loan l ON c.CopyID = l.CopyID
WHERE l.Loan_date BETWEEN :semester_start AND :semester_end
GROUP BY b.BID, b.Title
ORDER BY Borrow_Count DESC
LIMIT 10;

#Question 10
SELECT m.MID, m.Name
FROM Member m
LEFT JOIN Loan l
  ON m.MID = l.MID
 AND l.Return_date IS NOT NULL
 AND l.Return_date > l.Due_date
GROUP BY m.MID, m.Name
HAVING COUNT(l.LoanID) = 0;

#Question 11
SELECT l.LoanID, b.Title, c.CopyID, l.Loan_date, l.Due_date, l.Return_date, e.Name AS Processed_By
FROM Member m
JOIN Loan l ON m.MID = l.MID
JOIN Copy c ON l.CopyID = c.CopyID
JOIN Book b ON c.BID = b.BID
JOIN Employee e ON l.EID = e.EID
WHERE m.MID = :member_id
ORDER BY l.Loan_date DESC;
