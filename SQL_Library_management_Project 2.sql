CREATE DATABASE library_Project_2;

-- Library Management System - Project_2

-- Creating Branch Table
DROP TABLE IF EXISTS branch;
CREATE TABLE branch
(
	branch_id VARCHAR(20) PRIMARY KEY,
	manager_id VARCHAR(20),
	branch_address VARCHAR(55),
	contact_no VARCHAR(20)
);

ALTER TABLE branch
MODIFY contact_no VARCHAR(30);


DROP TABLE IF EXISTS employees;
CREATE TABLE employees
( 
	emp_id VARCHAR(25) PRIMARY KEY,
	emp_name VARCHAR(50),
	position VARCHAR(55),
    salary INT,
	branch_id VARCHAR(20) -- FK
);

ALTER TABLE employees
MODIFY emp_id VARCHAR(25),
MODIFY position VARCHAR(55),
MODIFY salary INT,
MODIFY branch_id VARCHAR(20);


DROP TABLE IF EXISTS books;
CREATE TABLE books
( 								
	isbn VARCHAR(30) PRIMARY KEY,
	book_title VARCHAR(75),
	category VARCHAR(40),
    rental_price FLOAT,
    status_ VARCHAR(10),
    author VARCHAR(30),
	publisher VARCHAR(55)
);

DROP TABLE IF EXISTS members;
CREATE TABLE members
( 							
	member_id VARCHAR(30) PRIMARY KEY,
	member_name VARCHAR(75),
	member_address VARCHAR(25),
    reg_date DATE
);

ALTER TABLE members
MODIFY member_id VARCHAR(30),
MODIFY member_name VARCHAR(75),
MODIFY member_address VARCHAR(25),
MODIFY reg_date DATE;


DROP TABLE IF EXISTS issued_status;
CREATE TABLE issued_status
( 				
	issued_id VARCHAR(20) PRIMARY KEY, 
	issued_member_id VARCHAR(50), -- FK
	issued_book_name VARCHAR(68),
	issued_date DATE,
	issued_book_isbn VARCHAR(39), -- FK
	issued_emp_id VARCHAR(10) -- FK
);

ALTER TABLE issued_status
	MODIFY issued_id VARCHAR(20),
	MODIFY issued_member_id VARCHAR(55),
	MODIFY issued_book_name VARCHAR(70),
	MODIFY issued_date DATE,
	MODIFY issued_book_isbn VARCHAR(39),
	MODIFY issued_emp_id VARCHAR(20);
    
    
-- Inserting data into issued_status
INSERT INTO issued_status(issued_id, issued_member_id, issued_book_name, issued_date, issued_book_isbn, issued_emp_id)
VALUES
('IS110', 'C110', 'The Alchemist', '2024-03-14', '978-0-307-37840-1', 'E105'),
('IS111', 'C109', 'Harry Potter and the Sorcerers Stone', '2024-03-15', '978-0-679-76489-8', 'E105'),
('IS112', 'C109', 'A Game of Thrones', '2024-03-16', '978-0-09-957807-9', 'E106'),
('IS113', 'C109', 'A Peoples History of the United States', '2024-03-17', '978-0-393-05081-8', 'E106'),
('IS114', 'C109', 'The Guns of August', '2024-03-18', '978-0-19-280551-1', 'E106'),
('IS115', 'C109', 'The Histories', '2024-03-19', '978-0-14-044930-3', 'E107'),
('IS116', 'C110', 'Guns, Germs, and Steel: The Fates of Human Societies', '2024-03-20', '978-0-393-91257-8', 'E107'),
('IS117', 'C110', '1984', '2024-03-21', '978-0-679-64115-3', 'E107'),
('IS118', 'C101', 'Pride and Prejudice', '2024-03-22', '978-0-14-143951-8', 'E108'),
('IS119', 'C110', 'Brave New World', '2024-03-23', '978-0-452-28240-7', 'E108'),
('IS120', 'C110', 'The Road', '2024-03-24', '978-0-670-81302-4', 'E108'),
('IS121', 'C102', 'The Shining', '2024-03-25', '978-0-385-33312-0', 'E109'),
('IS122', 'C102', 'Fahrenheit 451', '2024-03-26', '978-0-451-52993-5', 'E109'),
('IS123', 'C103', 'Dune', '2024-03-27', '978-0-345-39180-3', 'E109'),
('IS124', 'C104', 'Where the Wild Things Are', '2024-03-28', '978-0-06-025492-6', 'E110'),
('IS125', 'C105', 'The Kite Runner', '2024-03-29', '978-0-06-112241-5', 'E110'),
('IS126', 'C105', 'Charlotte''s Web', '2024-03-30', '978-0-06-440055-8', 'E110'),
('IS127', 'C105', 'Beloved', '2024-03-31', '978-0-679-77644-3', 'E110'),
('IS128', 'C105', 'A Tale of Two Cities', '2024-04-01', '978-0-14-027526-3', 'E110'),
('IS129', 'C105', 'The Stand', '2024-04-02', '978-0-7434-7679-3', 'E110'),
('IS130', 'C106', 'Moby Dick', '2024-04-03', '978-0-451-52994-2', 'E101'),
('IS131', 'C106', 'To Kill a Mockingbird', '2024-04-04', '978-0-06-112008-4', 'E101'),
('IS132', 'C106', 'The Hobbit', '2024-04-05', '978-0-7432-7356-4', 'E106'),
('IS133', 'C107', 'Angels & Demons', '2024-04-06', '978-0-7432-4722-5', 'E106'),
('IS134', 'C107', 'The Diary of a Young Girl', '2024-04-07', '978-0-375-41398-8', 'E106'),
('IS135', 'C107', 'Sapiens: A Brief History of Humankind', '2024-04-08', '978-0-307-58837-1', 'E108'),
('IS136', 'C107', '1491: New Revelations of the Americas Before Columbus', '2024-04-09', '978-0-7432-7357-1', 'E102'),
('IS137', 'C107', 'The Catcher in the Rye', '2024-04-10', '978-0-553-29698-2', 'E103'),
('IS138', 'C108', 'The Great Gatsby', '2024-04-11', '978-0-525-47535-5', 'E104'),
('IS139', 'C109', 'Harry Potter and the Sorcerers Stone', '2024-04-12', '978-0-679-76489-8', 'E105'),
('IS140', 'C110', 'Animal Farm', '2024-04-13', '978-0-330-25864-8', 'E102');


DROP TABLE IF EXISTS return_status;
CREATE TABLE return_status
( 						
	return_id VARCHAR(30) PRIMARY KEY,
	issued_id VARCHAR(75), -- FK
	return_book_name VARCHAR(75),
    return_date DATE,
    return_book_isbn VARCHAR(30)
);

ALTER TABLE return_status
MODIFY return_id VARCHAR(55),
MODIFY return_book_name VARCHAR(70),
MODIFY return_date DATE,
MODIFY return_book_isbn VARCHAR(60);

INSERT INTO return_status(return_id, issued_id, return_date) 
VALUES
('RS107', 'IS109', '2024-05-07');


-- FOREIGN KEY
ALTER TABLE issued_status
ADD CONSTRAINT fk_members
FOREIGN KEY (issued_member_id)
REFERENCES members(member_id);

ALTER TABLE issued_status
ADD CONSTRAINT fk_books
FOREIGN KEY (issued_book_isbn)
REFERENCES books(isbn);

ALTER TABLE issued_status
ADD CONSTRAINT fk_emp_id
FOREIGN KEY (issued_emp_id)
REFERENCES employees(emp_id);

ALTER TABLE return_status
ADD CONSTRAINT fk_returned
FOREIGN KEY (issued_id)
REFERENCES issued_status(issued_id);

ALTER TABLE employees
ADD CONSTRAINT fk_branch_id
FOREIGN KEY (branch_id)
REFERENCES branch(branch_id);

-- SOLVING PROJECT QUESTIONS

-- Create a New Book Record -- "978-1-60129-456-2', 'To Kill a Mockingbird', 'Classic', 6.00, 'yes', 'Harper Lee', 'J.B. Lippincott & Co.')"
SELECT * FROM library_project_2.books;
INSERT INTO books
(
isbn, book_title, 
category, rental_price,
status_, author, publisher
)
VALUES
('978-1-60129-456-2', 'To Kill a Mockingbird',
'Classic', 6.00, 
'yes', 'Harper Lee', 
'J.B. Lippincott & Co.');
SELECT * FROM books;

-- Update an Existing Member's Address
SELECT * FROM members;
UPDATE members
SET member_address = '129 Main St'
WHERE member_id = 'C101';

-- Delete a Record from the Issued Status Table -- Objective: Delete the record with issued_id = 'IS121' from the issued_status table.
DELETE FROM issued_status
WHERE issued_id = 'IS121';

-- Retrieve All Books Issued by a Specific Employee -- Objective: Select all books issued by the employee with emp_id = 'E101'.
SELECT 
issued_emp_id, issued_book_name
FROM issued_status
WHERE issued_emp_id = 'E101';

-- List Members Who Have been Issued More Than One Book -- Objective: Use GROUP BY to find members who have issued more than one book.
SELECT 
issued_member_id,
COUNT(issued_book_name)
AS books_count
FROM issued_status
GROUP BY issued_member_id
HAVING books_count > 1;

-- Data Analysis & Findings


-- Retrieve All Books in a Specific Category
SELECT
book_title, 
category
FROM books
WHERE category = 'classic';

-- Find Total Rental Income by Category:
SELECT
SUM(rental_price)
AS total_rental_income,
category
FROM books
GROUP BY category
ORDER BY SUM(rental_price) DESC;

-- List Members Who Registered in the Last 180 Days:
SELECT 
member_id, member_name
FROM members
WHERE reg_date >=
DATE_SUB(CURDATE(), INTERVAL 180 day);

-- List Employees with Their Branch Manager's Name and their branch details:
SELECT
e.emp_name,
b.branch_id, b.manager_id,
b.branch_address, b.contact_no
FROM employees e
JOIN branch b
ON e.branch_id = b.branch_id;

-- Create a Table of Books with Rental Price Above a Certain Threshold(3.5):
CREATE TABLE high_priced_books 
(SELECT book_title, rental_price
FROM books
WHERE rental_price > 3.5);

-- Retrieve the List of Books Not Yet Returned
SELECT *
FROM issued_status i
LEFT JOIN return_status r
ON i.issued_id = r.issued_id
WHERE r.return_book_name IS NULL;

-- Write a query to identify members who have overdue books (assume a 30-day return period). 
-- Display the member's_id, member's name, book title, issue date, and days overdue.


SELECT 
	m.member_id, 
	m.member_name, 
	bk.book_title, 
	ist.issued_date,
    current_date() - ist.issued_date AS overdues_day
FROM members AS m
JOIN issued_status AS ist
	ON m.member_id = ist.issued_member_id
JOIN books AS bk
	ON bk.isbn = ist.issued_book_isbn
LEFT JOIN return_status AS rs
	ON rs.issued_id = ist.issued_id 
WHERE rs.return_date >= date_add(ist.issued_date, interval 30 day)
ORDER BY 2;

-- Write a query to update the status of books in the books table to "Yes" when they are returned (based on entries in the return_status table).


UPDATE books
SET status_ = "No"
WHERE isbn = '978-0-06-025492-6';
SELECT * FROM books;

SELECT * FROM issued_status
WHERE issued_book_isbn = '978-0-06-112008-4';

INSERT INTO return_status (return_id, issued_id, return_date, return_book_isbn)
VALUES ('RS125', 'IS124', current_date(), '978-0-06-025492-6');
SELECT * FROM return_status;

UPDATE return_status
SET return_date = 'RS125'
WHERE return_id = 125;

INSERT INTO return_status (return_id, issued_id, return_date, return_book_isbn)
VALUES ('RS128', 'IS131', current_date(), '978-0-06-112008-4');
SELECT * FROM return_status;

UPDATE books
SET status_ = 'Yes'
WHERE isbn = 'IS131';

/*
Create a query that generates a performance report for each branch, 
showing the number of books issued, 
the number of books returned, 
and the total revenue generated from book rentals.
*/


CREATE TABLE branch_reports
AS
SELECT 
	brh.branch_id,
	brh.manager_id,  
	COUNT(ist.issued_book_name) AS no_of_books_issued, 
	COUNT(rs.return_id) AS no_of_books_returned,
	SUM(bk.rental_price) AS total_revenue
FROM 
(
SELECT *
FROM books AS bk
JOIN issued_status AS ist
ON bk.isbn = ist.issued_book_isbn
JOIN return_status AS rs
ON rs.issued_id = ist.issued_id
JOIN employees AS emp
ON ist.issued_emp_id = emp.emp_id
JOIN branch AS brh
ON brh.branch_id = emp.branch_id
)
GROUP BY 1, 2;

SELECT * FROM branch_reports;

/* Use the CREATE TABLE AS (CTAS) statement to 
create a new table active_members 
containing members who have issued at least one book in the last 2 years.
*/

CREATE TABLE active_members
AS 
SELECT 
	DISTINCT issued_member_id AS member_id,
	issued_book_name AS book_issued,
    issued_date
FROM
issued_status
WHERE issued_date >= current_date() - INTERVAL 2 year;

select * from active_members;

/*
Write a query to find the top 3 employees
 who have processed the most book issues. 
 Display the employee name, number of books processed, and their branch.
*/

SELECT 
	ist.issued_emp_id,
	e.emp_name,
	count(ist.issued_book_name) AS number_of_books_issued,
	e.branch_id
FROM issued_status AS ist
JOIN employees AS e
ON ist.issued_emp_id = e.emp_id
GROUP BY 1
ORDER BY 3 DESC
LIMIT 3;

















