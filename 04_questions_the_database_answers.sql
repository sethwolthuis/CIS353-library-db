--Questions the database answers

--Question 1:  Which copies of a given title are available right now, and what condition are they in?
SELECT b.title, c.copyID, c.status, c.condition
FROM Book b
JOIN Copy c
    ON b.bookID = c.bookID
LEFT JOIN Loan l
    ON c.copyID = l.copyID
    AND l.return_date IS NULL
WHERE b.title = 'The Hobbit'
    AND c.status = 'available'
    AND l.loanID IS NULL;

    
--Question 2: Which loans are overdue, and which member has one
SELECT l.loanID, l.loan_date, l.due_date, m.memberID, m.name AS member_name, c.copyID, b.title
FROM Loan l
JOIN member m ON l.memberID = m.memberID
JOIN copy c ON l.copyID = c.copyID
JOIN book b ON c.bookID = b.bookID
WHERE l.return_date IS NULL
  AND l.due_date < current_date;


--Question 3: What does a given member currently have checked out, and when is the item due?
SELECT b.Title, c.CopyID, l.Loan_date, l.Due_date
FROM Member m
JOIN Loan l ON m.MemberID = l.MemberID
JOIN Copy c ON l.CopyID = c.CopyID
JOIN Book b ON c.BookID = b.BookID
WHERE m.MemberID = 5
  AND l.Return_date IS NULL;

--Question 4: How many loans did each employee process this month?
SELECT e.EmployeeID, e.Name AS Employee_Name, COUNT(l.LoanID) AS Loans_This_Month
FROM Employee e
LEFT JOIN Loan l
  ON e.EmployeeID = l.EmployeeID
 AND l.Loan_date >= DATE_TRUNC('month', CURRENT_DATE)
 AND l.Loan_date < DATE_TRUNC('month', CURRENT_DATE) + INTERVAL '1 month'
GROUP BY e.EmployeeID, e.Name;

--Question 5: Which books are in a given genre, and who wrote them?
SELECT b.BookID, b.Title, a.First_name, a.Last_name
FROM Genre g
JOIN Book_Genre bg ON g.GenreID = bg.GenreID
JOIN Book b ON bg.BookID = b.BookID
JOIN Book_Author ba ON b.BookID = ba.BookID
JOIN Author a ON ba.AuthorID = a.AuthorID
WHERE g.Name = 'Science Fiction';

--Question 6: Which books by a given author does the library own, and how many copies of each?
SELECT b.BookID, b.Title, COUNT(c.CopyID) AS Copy_Count
FROM Author a
JOIN Book_Author ba ON a.AuthorID = ba.AuthorID
JOIN Book b ON ba.BookID = b.BookID
LEFT JOIN Copy c ON b.BookID = c.BookID
WHERE a.AuthorID = 6
GROUP BY b.BookID, b.Title;

--Question 7: Which titles have no copies available because every copy is on loan, lost, or damaged?
select b.bookid, b.title
from book b
where not exists (
    select 1
    from copy c
    where c.bookid = b.bookid
    and c.status = 'available'
    and not exists (
      select 1
      from loan l
      where l.copyid = c.copyid
      and l.return_date is null
    )
);

--Question 8: Which publishers supply the most titles in the collection?
SELECT p.PubID, p.Name AS Publisher_Name, COUNT(b.BookID) AS Title_Count
FROM Publisher p
JOIN Book b ON p.PubID = b.PubID
GROUP BY p.PubID, p.Name
ORDER BY Title_Count DESC;

--Question 9: What are the 10 most-borrowed titles this semester?
SELECT b.BookID, b.Title, COUNT(l.LoanID) AS Borrow_Count
FROM Book b
JOIN Copy c ON b.BookID = c.BookID
JOIN Loan l ON c.CopyID = l.CopyID
WHERE l.Loan_date BETWEEN '01-jan-2025' AND '30-Apr-2025'
GROUP BY b.BookID, b.Title
ORDER BY Borrow_Count DESC
LIMIT 10;

--Question 10: Which members have never returned a loan that is past due?
SELECT m.MemberID, m.Name
FROM Member m
WHERE NOT EXISTS (
    SELECT 1
    FROM Loan l
    WHERE l.MemberID = m.MemberID
    and l.Return_date > l.Due_date
);


--Question 11: What is a member’s full borrowing history?
SELECT l.LoanID, b.Title, c.CopyID, l.Loan_date, l.Due_date, l.Return_date, e.Name AS Processed_By
FROM Member m
JOIN Loan l ON m.MemberID = l.MemberID
JOIN Copy c ON l.CopyID = c.CopyID
JOIN Book b ON c.BookID = b.BookID
JOIN Employee e ON l.EmployeeID = e.EmployeeID
WHERE m.MemberID = 7
ORDER BY l.Loan_date DESC;
