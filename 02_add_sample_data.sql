begin;

--insert sample membership type data
insert into membership_type values(1, 'Basic', 3, 14);
insert into membership_type values(2, 'Premium', 8, 28);

--insert sample genre data
insert into genre values(1, 'Fantasy');
insert into genre values(2, 'Science Fiction');
insert into genre values(3, 'Mystery');
insert into genre values(4, 'Romance');
insert into genre values(5, 'Historical Fiction');
insert into genre values(6, 'Horror');
insert into genre values(7, 'Young Adult');
insert into genre values(8, 'Classic');

--insert sample publisher data
insert into publisher values(1, 'Houghton Mifflin', 'Boston');
insert into publisher values(2, 'Penguin Random House', 'New York');
insert into publisher values(3, 'HarperCollins', 'New York');
insert into publisher values(4, 'Scholastic', 'New York');
insert into publisher values(5, 'Bloomsbury', 'London');
insert into publisher values(6, 'Tor Books', 'New York');
insert into publisher values(7, 'Macmillan', 'London');
insert into publisher values(8, 'Hachette', 'Paris');

--insert sample author data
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

--insert sample book data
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

--insert sample book_author data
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

--insert sample book_genre data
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

--insert sample employee data
insert into employee values(1, 'Maria Lopez', 52000.00);
insert into employee values(2, 'James Carter', 41000.00);
insert into employee values(3, 'Aisha Khan', 38500.00);
insert into employee values(4, 'Tom Becker', 45250.50);
insert into employee values(5, 'Lily Nguyen', 36000.00);

--insert sample member data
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

--insert sample member phone data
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

--insert sample book copy data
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

--insert sample loan data
insert into loan
select g,
       to_date('01-Jan-2025', 'DD-Mon-YYYY') + mod(g, 365),
       to_date('01-Jan-2025', 'DD-Mon-YYYY') + mod(g, 365) + 14,
       to_date('01-Jan-2025', 'DD-Mon-YYYY') + mod(g, 365) + 7,
       mod(g, 60) + 1,
       mod(g, 20) + 1,
       mod(g / 20, 5) + 1
from generate_series(1, 5000) as g;

--loans with no return date
insert into loan values(5001, '20-Nov-2026', '04-Dec-2026', null, 1, 5, 1);
insert into loan values(5002, '25-Nov-2026', '09-Dec-2026', null, 4, 5, 2);
insert into loan values(5003, '15-Nov-2026', '13-Dec-2026', null, 7, 3, 3);
insert into loan values(5004, '01-Nov-2026', '15-Nov-2026', null, 13, 8, 4);
insert into loan values(5005, '01-Oct-2026', '29-Oct-2026', null, 22, 12, 5);
insert into loan values(5006, '28-Nov-2026', '26-Dec-2026', null, 40, 15, 1);

commit;