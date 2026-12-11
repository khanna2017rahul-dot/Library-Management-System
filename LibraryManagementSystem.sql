IF DB_ID('LibraryDB') IS NULL
    CREATE DATABASE LibraryDB;


USE LibraryDB;


DROP VIEW IF EXISTS dbo.Book_Details;
DROP TABLE IF EXISTS dbo.Issued_Books;
DROP TABLE IF EXISTS dbo.Books;
DROP TABLE IF EXISTS dbo.Members;


CREATE TABLE Members (
    member_id INT PRIMARY KEY,
    name VARCHAR(50) NOT NULL,
    email VARCHAR(100) UNIQUE,
    phone VARCHAR(15)
);

CREATE TABLE Books (
    book_id INT PRIMARY KEY,
    title VARCHAR(100) NOT NULL,
    author VARCHAR(50),
    price DECIMAL(8,2) CHECK (price > 0),
    quantity INT CHECK (quantity >= 0),
    category VARCHAR(30)
);

CREATE TABLE Issued_Books (
    issue_id INT PRIMARY KEY,
    member_id INT,
    book_id INT,
    issue_date DATE,
    return_date DATE,
    FOREIGN KEY (member_id) REFERENCES Members(member_id),
    FOREIGN KEY (book_id) REFERENCES Books(book_id)
);


INSERT INTO Members VALUES
(1, 'Jaskaran', 'jaskaran@gmail.com', '9876543210'),
(2, 'Rahul', 'rahul@gmail.com', '9876543211'),
(3, 'Aman', 'aman@gmail.com', '9876543212'),
(4, 'Simran', 'simran@gmail.com', '9876543213'),
(5, 'Karan', 'karan@gmail.com', '9876543214');

INSERT INTO Books VALUES
(101, 'Atomic Habits', 'James Clear', 450, 10, 'Self Help'),
(102, 'Harry Potter', 'J K Rowling', 600, 5, 'Fantasy'),
(103, 'Clean Code', 'Robert Martin', 750, 8, 'Programming'),
(104, 'The Alchemist', 'Paulo Coelho', 350, 12, 'Fiction'),
(105, '1984', 'George Orwell', 400, 7, 'Fiction');

INSERT INTO Issued_Books VALUES
(1, 1, 101, '2026-11-01', '2026-11-15'),
(2, 2, 102, '2026-11-05', NULL),
(3, 1, 103, '2026-11-10', NULL),
(4, 3, 104, '2026-11-12', '2026-11-20'),
(5, 4, 105, '2026-11-15', NULL);


UPDATE Books SET price = 500 WHERE book_id = 101;

UPDATE Books SET quantity = quantity - 1 WHERE book_id = 102;

UPDATE Members SET phone = '9999999999' WHERE member_id = 1;

DELETE FROM Issued_Books WHERE issue_id = 5;

SELECT * FROM Members;
SELECT * FROM Books;
SELECT * FROM Issued_Books;

SELECT * FROM Books WHERE price > 400;

SELECT * FROM Books ORDER BY price DESC;

SELECT COUNT(*) AS Total_Members FROM Members;

SELECT COUNT(*) AS Total_Books FROM Books;

SELECT AVG(price) AS Average_Price FROM Books;

SELECT MAX(price) AS Highest_Price FROM Books;

SELECT MIN(price) AS Lowest_Price FROM Books;

SELECT SUM(quantity) AS Total_Available_Books FROM Books;

SELECT category, COUNT(*) AS Total_Books
FROM Books
GROUP BY category;

SELECT category, AVG(price) AS Average_Price
FROM Books
GROUP BY category
HAVING AVG(price) > 400;

SELECT m.name, b.title, i.issue_date, i.return_date
FROM Issued_Books i
INNER JOIN Members m ON i.member_id = m.member_id
INNER JOIN Books b ON i.book_id = b.book_id;

SELECT m.name, i.issue_id
FROM Members m
LEFT JOIN Issued_Books i ON m.member_id = i.member_id;

SELECT b.title, i.issue_id
FROM Issued_Books i
RIGHT JOIN Books b ON i.book_id = b.book_id;

SELECT m.name
FROM Members m
WHERE m.member_id IN (
    SELECT member_id FROM Issued_Books
);

SELECT * FROM Books
WHERE price > (SELECT AVG(price) FROM Books);

SELECT book_id, title, author, price, quantity, category
FROM Books;

GRANT SELECT, INSERT, UPDATE ON SCHEMA::dbo TO library_user;

REVOKE UPDATE ON SCHEMA::dbo FROM library_user;

ALTER TABLE Books ALTER COLUMN title VARCHAR(150) NOT NULL;
