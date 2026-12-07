create table genre(
    genreid int,
    name varchar2(40) not null,
    primary key(genreid)
);

create table publisher(
    pubid int,
    name varchar2(80) not null,
    city varchar2(60),
    primary key(pubid)
);

create table author(
    authorid int,
    first_name varchar2(40),
    last_name varchar2(40) not null,
    primary key(authorid)
);

create table book(
    bookid int,
    isbn varchar2(13),
    title varchar2(80) not null,
    date_published date,
    pubid int not null,
    primary key(bookid),
    foreign key(pubid) references publisher(pubid)
);

create table book_author(
    bookid int,
    authorid int,
    primary key(bookid, authorid),
    foreign key(bookid) references book(bookid) on delete cascade,
    foreign key(authorid) references author(authorid)
);

create table book_genre(
    bookid int,
    genreid int,
    primary key(bookid, genreid),
    foreign key(bookid) references book(bookid) on delete cascade,
    foreign key(genreid) references genre(genreid)
);

create table copy(
    copyid int,
    status varchar2(20) not null check(status = 'available' or status = 'lost' or status = 'damaged' or status = 'in repair'),
    condition varchar2(20) not null check(condition = 'new' or condition = 'good' or condition = 'fair' or condition = 'poor'),
    bookid int not null,
    primary key(copyid),
    foreign key(bookid) references book(bookid)
);

create table membership_type(
    typeid int,
    type_name varchar2(40) not null,
    max_loans int not null check(max_loans > 0),
    loan_days int not null check(loan_days > 0),
    primary key(typeid)
);

create table member(
    memberid int,
    name varchar2(40) not null,
    typeid int not null,
    primary key(memberid),
    foreign key(typeid) references membership_type(typeid)
);

create table member_phone(
    memberid int,
    phone_number varchar2(20),
    primary key(memberid, phone_number),
    foreign key(memberid) references member(memberid) on delete cascade
);

create table employee(
    employeeid int,
    name varchar2(40) not null,
    salary numeric(10,2) not null check(salary > 0),
    primary key(employeeid)
);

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

create unique index idx_book_isbn on book(isbn);
create unique index idx_genre_name on genre(name);
create unique index idx_membership_type_name on membership_type(type_name);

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

