/*CIS 353 - Library Catalog & Lending System
--Create tables for library database

--Normalization: In every table, the only things that determine other columns are unique keys (BCNF)
--Authors, genres, and phone numbers can have more than one value, so they got their own tables. 

--Key FD's: 
    loanid -> loan_date, due_date, return_date, copyid, memberid, employeeid
    copyid -> status, condition, bookid
    bookid -> isbn, title, date_published, pubid
    pubid -> publisher name, city
    authorid -> first_name, last_name
    genreid -> genre name
    memberid -> member name, typeid
    typeid -> type_name, max_loans, loan_days
    employeeid -> employee name, salary
*/

--Create genre table
create table genre( 
    genreid int,
    name varchar(40) not null,
    primary key(genreid)
);

--Create publisher table
create table publisher(
    pubid int,
    name varchar(80) not null,
    city varchar(60),
    primary key(pubid)
);

--Create author table
create table author(
    authorid int,
    first_name varchar(40),
    last_name varchar(40) not null,
    primary key(authorid)
);

--Create book table
create table book(
    bookid int,
    isbn varchar(13),
    title varchar(80) not null,
    date_published date,
    pubid int not null,
    primary key(bookid),
    foreign key(pubid) references publisher(pubid)
);

--Create book_author table
create table book_author(
    bookid int,
    authorid int,
    primary key(bookid, authorid),
    foreign key(bookid) references book(bookid) on delete cascade,
    foreign key(authorid) references author(authorid)
);

--Create book_genre table
create table book_genre(
    bookid int,
    genreid int,
    primary key(bookid, genreid),
    foreign key(bookid) references book(bookid) on delete cascade,
    foreign key(genreid) references genre(genreid)
);

--Create copy table
create table copy(
    copyid int,
    status varchar(20) not null check(status = 'available' or status = 'lost' or status = 'damaged' or status = 'in repair'),
    condition varchar(20) not null check(condition = 'new' or condition = 'good' or condition = 'fair' or condition = 'poor'),
    bookid int not null,
    primary key(copyid),
    foreign key(bookid) references book(bookid)
);

--Create membership_type table
create table membership_type(
    typeid int,
    type_name varchar(40) not null,
    max_loans int not null check(max_loans > 0),
    loan_days int not null check(loan_days > 0),
    primary key(typeid)
);

--Create member table
create table member(
    memberid int,
    name varchar(40) not null,
    typeid int not null,
    primary key(memberid),
    foreign key(typeid) references membership_type(typeid)
);

--Create member_phone table
create table member_phone(
    memberid int,
    phone_number varchar(20),
    primary key(memberid, phone_number),
    foreign key(memberid) references member(memberid) on delete cascade
);

--Create employee table
create table employee(
    employeeid int,
    name varchar(40) not null,
    salary numeric(10,2) not null check(salary > 0),
    primary key(employeeid)
);

--Create loan table
create table loan(
    loanid int,
    loan_date date not null,
    due_date date not null,
    return_date date,
    copyid int not null,
    memberid int not null,
    employeeid int not null,
    primary key(loanid),
    check (due_date > loan_date),
    check (return_date is null or return_date >= loan_date),
    foreign key(copyid) references copy(copyid),
    foreign key(memberid) references member(memberid),
    foreign key(employeeid) references employee(employeeid)
);

--Create unique indexes for certain columns
create unique index idx_book_isbn on book(isbn);
create unique index idx_genre_name on genre(name);
create unique index idx_membership_type_name on membership_type(type_name);

begin;


--Insert sample membership type data
insert into membership_type values(1, 'Basic', 3, 14);
insert into membership_type values(2, 'Premium', 8, 28);

--Insert sample genre data
insert into genre values(1, 'Fantasy');
insert into genre values(2, 'Science Fiction');
insert into genre values(3, 'Mystery');
insert into genre values(4, 'Romance');
insert into genre values(5, 'Historical Fiction');
insert into genre values(6, 'Horror');
insert into genre values(7, 'Young Adult');
insert into genre values(8, 'Classic');

--Insert sample publisher data
insert into publisher values(1, 'Houghton Mifflin', 'Boston');
insert into publisher values(2, 'Penguin Random House', 'New York');
insert into publisher values(3, 'HarperCollins', 'New York');
insert into publisher values(4, 'Scholastic', 'New York');
insert into publisher values(5, 'Bloomsbury', 'London');
insert into publisher values(6, 'Tor Books', 'New York');
insert into publisher values(7, 'Macmillan', 'London');
insert into publisher values(8, 'Hachette', 'Paris');

--Insert sample author data
insert into author values(1, 'J.R.R.', 'Tolkien');
insert into author values(2, 'J.K.', 'Rowling');
insert into author values(3, 'George', 'Orwell');
insert into author values(4, 'Jane', 'Austen');
insert into author values(5, 'Agatha', 'Christie');
insert into author values(6, 'Stephen', 'King');
insert into author values(7, 'Suzanne', 'Collins');
insert into author values(8, 'Frank', 'Herbert');
insert into author values(9, 'Harper', 'Lee');
insert into author values(10, 'F. Scott', 'Fitzgerald');
insert into author values(11, 'Neil', 'Gaiman');
insert into author values(12, 'Terry', 'Pratchett');
insert into author values(13, 'Isaac', 'Asimov');
insert into author values(14, 'Mary', 'Shelley');
insert into author values(15, 'Arthur', 'Conan Doyle');

--Insert sample book data
insert into book values(1, '9780000000001', 'The Hobbit', '21-Sep-1937', 1);
insert into book values(2, '9780000000002', 'The Fellowship of the Ring', '29-Jul-1954', 1);
insert into book values(3, '9780000000003', 'Harry Potter and the Sorcerer''s Stone', '01-Sep-1998', 4);
insert into book values(4, '9780000000004', 'Harry Potter and the Chamber of Secrets', '02-Jun-1999', 4);
insert into book values(5, '9780000000005', 'Nineteen Eighty-Four', '08-Jun-1949', 2);
insert into book values(6, '9780000000006', 'Animal Farm', '17-Aug-1945', 2);
insert into book values(7, null, 'Pride and Prejudice', '28-Jan-1813', 2);
insert into book values(8, '9780000000008', 'Murder on the Orient Express', '01-Jan-1934', 3);
insert into book values(9, '9780000000009', 'And Then There Were None', '06-Nov-1939', 3);
insert into book values(10, '9780000000010', 'The Shining', '28-Jan-1977', 2);
insert into book values(11, '9780000000011', 'It', '15-Sep-1986', 2);
insert into book values(12, '9780000000012', 'The Hunger Games', '14-Sep-2008', 4);
insert into book values(13, '9780000000013', 'Dune', '01-Aug-1965', 2);
insert into book values(14, '9780000000014', 'To Kill a Mockingbird', '11-Jul-1960', 3);
insert into book values(15, '9780000000015', 'The Great Gatsby', '10-Apr-1925', 7);
insert into book values(16, '9780000000016', 'Good Omens', '01-May-1990', 3);
insert into book values(17, '9780000000017', 'American Gods', '19-Jun-2001', 3);
insert into book values(18, null, 'Frankenstein', '01-Jan-1818', 2);
insert into book values(19, '9780000000019', 'Foundation', '01-May-1951', 6);
insert into book values(20, '9780000000020', 'The Hound of the Baskervilles', '25-Mar-1902', 7);

--Insert sample book_author data
insert into book_author values(1, 1);
insert into book_author values(2, 1);
insert into book_author values(3, 2);
insert into book_author values(4, 2);
insert into book_author values(5, 3);
insert into book_author values(6, 3);
insert into book_author values(7, 4);
insert into book_author values(8, 5);
insert into book_author values(9, 5);
insert into book_author values(10, 6);
insert into book_author values(11, 6);
insert into book_author values(12, 7);
insert into book_author values(13, 8);
insert into book_author values(14, 9);
insert into book_author values(15, 10);
insert into book_author values(16, 11);
insert into book_author values(16, 12);
insert into book_author values(17, 11);
insert into book_author values(18, 14);
insert into book_author values(19, 13);
insert into book_author values(20, 15);

--Insert sample book_genre data
insert into book_genre values(1, 1);
insert into book_genre values(1, 8);
insert into book_genre values(2, 1);
insert into book_genre values(3, 1);
insert into book_genre values(3, 7);
insert into book_genre values(4, 1);
insert into book_genre values(4, 7);
insert into book_genre values(5, 2);
insert into book_genre values(5, 8);
insert into book_genre values(6, 8);
insert into book_genre values(7, 4);
insert into book_genre values(7, 8);
insert into book_genre values(8, 3);
insert into book_genre values(9, 3);
insert into book_genre values(10, 6);
insert into book_genre values(11, 6);
insert into book_genre values(12, 2);
insert into book_genre values(12, 7);
insert into book_genre values(13, 2);
insert into book_genre values(14, 5);
insert into book_genre values(14, 8);
insert into book_genre values(16, 1);
insert into book_genre values(17, 1);
insert into book_genre values(18, 2);
insert into book_genre values(18, 6);
insert into book_genre values(18, 8);
insert into book_genre values(19, 2);
insert into book_genre values(20, 3);

--Insert sample employee data
insert into employee values(1, 'Maria Lopez', 52000.00);
insert into employee values(2, 'James Carter', 41000.00);
insert into employee values(3, 'Aisha Khan', 38500.00);
insert into employee values(4, 'Tom Becker', 45250.50);
insert into employee values(5, 'Lily Nguyen', 36000.00);

--Insert sample member data
insert into member values(1, 'Emma Johnson', 1);
insert into member values(2, 'Liam Smith', 1);
insert into member values(3, 'Olivia Brown', 2);
insert into member values(4, 'Noah Davis', 1);
insert into member values(5, 'Ava Wilson', 1);
insert into member values(6, 'Ethan Moore', 2);
insert into member values(7, 'Sophia Taylor', 1);
insert into member values(8, 'Mason Anderson', 1);
insert into member values(9, 'Isabella Thomas', 2);
insert into member values(10, 'Lucas Jackson', 1);
insert into member values(11, 'Mia White', 1);
insert into member values(12, 'Logan Harris', 2);
insert into member values(13, 'Charlotte Martin', 1);
insert into member values(14, 'Elijah Thompson', 1);
insert into member values(15, 'Amelia Garcia', 2);
insert into member values(16, 'James Martinez', 1);
insert into member values(17, 'Harper Robinson', 1);
insert into member values(18, 'Benjamin Clark', 2);
insert into member values(19, 'Evelyn Lewis', 1);
insert into member values(20, 'Henry Walker', 1);

--Insert sample member phone data
insert into member_phone values(1, '616-555-0101');
insert into member_phone values(2, '616-555-0102');
insert into member_phone values(3, '616-555-0103');
insert into member_phone values(4, '616-555-0104');
insert into member_phone values(5, '616-555-0105');
insert into member_phone values(6, '616-555-0106');
insert into member_phone values(7, '616-555-0107');
insert into member_phone values(8, '616-555-0108');
insert into member_phone values(9, '616-555-0109');
insert into member_phone values(10, '616-555-0110');
insert into member_phone values(10, '616-555-0210');
insert into member_phone values(11, '616-555-0111');
insert into member_phone values(12, '616-555-0112');
insert into member_phone values(13, '616-555-0113');
insert into member_phone values(14, '616-555-0114');
insert into member_phone values(15, '616-555-0115');
insert into member_phone values(16, '616-555-0116');
insert into member_phone values(17, '616-555-0117');
insert into member_phone values(18, '616-555-0118');
insert into member_phone values(19, '616-555-0119');
insert into member_phone values(20, '616-555-0120');
insert into member_phone values(20, '616-555-0220');

--Insert sample book copy data
insert into copy values(1, 'available', 'good', 1);
insert into copy values(2, 'available', 'new', 1);
insert into copy values(3, 'available', 'fair', 1);
insert into copy values(4, 'available', 'good', 2);
insert into copy values(5, 'lost', 'good', 2);
insert into copy values(6, 'available', 'poor', 2);
insert into copy values(7, 'available', 'new', 3);
insert into copy values(8, 'available', 'good', 3);
insert into copy values(9, 'available', 'good', 3);
insert into copy values(10, 'available', 'good', 4);
insert into copy values(11, 'available', 'fair', 4);
insert into copy values(12, 'available', 'new', 4);
insert into copy values(13, 'available', 'good', 5);
insert into copy values(14, 'available', 'good', 5);
insert into copy values(15, 'available', 'fair', 5);
insert into copy values(16, 'available', 'new', 6);
insert into copy values(17, 'damaged', 'poor', 6);
insert into copy values(18, 'available', 'good', 6);
insert into copy values(19, 'available', 'fair', 7);
insert into copy values(20, 'available', 'good', 7);
insert into copy values(21, 'available', 'good', 7);
insert into copy values(22, 'available', 'good', 8);
insert into copy values(23, 'available', 'new', 8);
insert into copy values(24, 'available', 'fair', 8);
insert into copy values(25, 'available', 'good', 9);
insert into copy values(26, 'available', 'good', 9);
insert into copy values(27, 'available', 'poor', 9);
insert into copy values(28, 'available', 'fair', 10);
insert into copy values(29, 'in repair', 'poor', 10);
insert into copy values(30, 'available', 'good', 10);
insert into copy values(31, 'available', 'good', 11);
insert into copy values(32, 'available', 'new', 11);
insert into copy values(33, 'available', 'good', 11);
insert into copy values(34, 'lost', 'good', 12);
insert into copy values(35, 'damaged', 'poor', 12);
insert into copy values(36, 'in repair', 'fair', 12);
insert into copy values(37, 'available', 'new', 13);
insert into copy values(38, 'available', 'good', 13);
insert into copy values(39, 'available', 'good', 13);
insert into copy values(40, 'available', 'good', 14);
insert into copy values(41, 'available', 'fair', 14);
insert into copy values(42, 'available', 'good', 14);
insert into copy values(43, 'available', 'good', 15);
insert into copy values(44, 'available', 'new', 15);
insert into copy values(45, 'available', 'good', 15);
insert into copy values(46, 'available', 'good', 16);
insert into copy values(47, 'available', 'fair', 16);
insert into copy values(48, 'available', 'new', 16);
insert into copy values(49, 'available', 'good', 17);
insert into copy values(50, 'available', 'good', 17);
insert into copy values(51, 'available', 'fair', 17);
insert into copy values(52, 'available', 'poor', 18);
insert into copy values(53, 'available', 'fair', 18);
insert into copy values(54, 'available', 'good', 18);
insert into copy values(55, 'available', 'new', 19);
insert into copy values(56, 'available', 'good', 19);
insert into copy values(57, 'available', 'good', 19);
insert into copy values(58, 'available', 'good', 20);
insert into copy values(59, 'available', 'fair', 20);
insert into copy values(60, 'available', 'good', 20);

--Insert sample loan data
insert into loan
select g,
       to_date('01-Jan-2025', 'DD-Mon-YYYY') + mod(g, 365),
       to_date('01-Jan-2025', 'DD-Mon-YYYY') + mod(g, 365) + 14,
       to_date('01-Jan-2025', 'DD-Mon-YYYY') + mod(g, 365) + 7,
       mod(g, 60) + 1,
       mod(g, 20) + 1,
       mod(g / 20, 5) + 1
from generate_series(1, 5000) as g;

--Loans with no return date
insert into loan values(5001, '20-Nov-2026', '04-Dec-2026', null, 1, 5, 1);
insert into loan values(5002, '25-Nov-2026', '09-Dec-2026', null, 4, 5, 2);
insert into loan values(5003, '15-Nov-2026', '13-Dec-2026', null, 7, 3, 3);
insert into loan values(5004, '01-Nov-2026', '15-Nov-2026', null, 13, 8, 4);
insert into loan values(5005, '01-Oct-2026', '29-Oct-2026', null, 22, 12, 5);
insert into loan values(5006, '28-Nov-2026', '26-Dec-2026', null, 40, 15, 1);

commit;


--Checkout and return operations for library system

--Stored procedure to checkout a book
--looks up the member's loan days so due_date = loan_date + loan_days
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
  --Look up how many days this member's memberships type allows for loans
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

--Member 7 checks out copy 2 and it was processed by employee 2
call checkout_book(5007, 2, 7, 2, null);

--Transaction: a return is two updates (loan and copy)
--begin/commit make it so a loan can't be closed while the copy status is wrong
BEGIN;
UPDATE Loan
    SET Return_date = current_date
  WHERE CopyID = 1
    AND Return_date IS NULL;

UPDATE Copy
    SET Status = 'damaged', condition = 'poor'
  WHERE CopyID = 1;
COMMIT;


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
 AND l.Loan_date BETWEEN '01-Dec-2026' AND '31-Dec-2026'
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


--Index: One open loan per copy

--Run before the index 
EXPLAIN SELECT * FROM loan WHERE CopyID = 1 AND Return_Date IS NULL;

--Adds the index
CREATE UNIQUE INDEX idx_loan_open_copy
ON Loan (CopyID)
WHERE Return_Date IS NULL;

--Run after the index to show the changes
EXPLAIN SELECT * FROM loan WHERE CopyID = 1 AND Return_Date IS NULL;