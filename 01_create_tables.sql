--Create tables for library database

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