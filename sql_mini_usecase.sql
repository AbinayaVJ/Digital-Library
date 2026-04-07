CREATE DATABASE Library;
USE Library;
CREATE TABLE Books (BookID INT PRIMARY KEY AUTO_INCREMENT,Title VARCHAR(100) NOT NULL,Author VARCHAR(100),Category VARCHAR(50) NOT NULL);
CREATE TABLE Students (StudentID INT PRIMARY KEY AUTO_INCREMENT,Name VARCHAR(100) NOT NULL,Email VARCHAR(100) UNIQUE,JoinDate DATE NOT NULL);
CREATE TABLE IssuedBooks (IssueID INT PRIMARY KEY AUTO_INCREMENT,StudentID INT,BookID INT,IssueDate DATE NOT NULL,ReturnDate DATE,
   FOREIGN KEY (StudentID) REFERENCES Students(StudentID),FOREIGN KEY (BookID) REFERENCES Books(BookID));

INSERT INTO Books (Title, Author, Category) VALUES('The psychology of money', 'Robert kiyoski', 'Finance'),('Data Structures', 'Mark Allen', 'Programming'),('History of India', 'Bipin Chandra', 'History'),('Physics Fundamentals', 'Resnick', 'Science'),('Fictional World', 'J.K. Rowling', 'Fiction');
INSERT INTO Students (Name, Email, JoinDate) VALUES('Abinaya', 'abi@mail.com', '2022-01-10'),('Jaya', 'jaya@mail.com', '2021-05-15'),('Sneha', 'sneha@mail.com', '2020-03-20');
INSERT INTO IssuedBooks (StudentID, BookID, IssueDate, ReturnDate) VALUES(1, 1, CURDATE() - INTERVAL 20 DAY, NULL),   (1, 4, CURDATE() - INTERVAL 5 DAY, NULL);

--  students who haven't returned books after 14 days
SELECT s.StudentID,s.Name,b.Title,ib.IssueDate FROM IssuedBooks ib INNER JOIN Students s ON ib.StudentID = s.StudentID JOIN Books b ON ib.BookID = b.BookID WHERE ib.ReturnDate IS NULL AND ib.IssueDate < CURDATE() - INTERVAL 14 DAY;

-- Most borrowed categories
SELECT b.Category, COUNT(*) AS TotalBorrowed FROM IssuedBooks ib INNER JOIN Books b ON ib.BookID = b.BookID GROUP BY b.Category ORDER BY TotalBorrowed DESC;

-- Students who haven't borrowed in last 3 years
SELECT * FROM Students s WHERE s.StudentID NOT IN (SELECT DISTINCT StudentID FROM IssuedBooks WHERE IssueDate >= CURDATE() - INTERVAL 3 YEAR);

-- DELETE inactive students
INSERT INTO Students (Name, Email, JoinDate) VALUES ('Akash', 'akash@mail.com', '2020-01-10'),('Meena', 'meena@mail.com', '2019-06-15'),('Kings', 'kings@mail.com', '2018-03-22');
DELETE FROM Students WHERE StudentID NOT IN (SELECT DISTINCT StudentID FROM IssuedBooks WHERE IssueDate >= CURDATE() - INTERVAL 3 YEAR);

-- Mark inactive instead of deleting
ALTER TABLE Students ADD COLUMN Status VARCHAR(20) DEFAULT 'ACTIVE'; 

UPDATE Students SET Status = 'INACTIVE' WHERE StudentID NOT IN (SELECT DISTINCT StudentID FROM IssuedBooks WHERE IssueDate >= CURDATE() - INTERVAL 3 YEAR);
select * from students;
