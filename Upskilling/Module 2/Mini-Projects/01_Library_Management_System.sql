CREATE DATABASE LibraryDB;

USE LibraryDB;

CREATE TABLE Books(

book_id INT PRIMARY KEY,
title VARCHAR(100),
author VARCHAR(100),
copies INT

);

CREATE TABLE Members(

member_id INT PRIMARY KEY,
name VARCHAR(50)

);

CREATE TABLE BorrowedBooks(

borrow_id INT PRIMARY KEY,
book_id INT,
member_id INT,

FOREIGN KEY(book_id)
REFERENCES Books(book_id),

FOREIGN KEY(member_id)
REFERENCES Members(member_id)

);

INSERT INTO Books
VALUES
(1,'DBMS','Korth',10),
(2,'Java','Herbert',15);

INSERT INTO Members
VALUES
(101,'Kushi'),
(102,'Ravi');