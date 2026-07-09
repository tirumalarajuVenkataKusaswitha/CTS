CREATE DATABASE BankDB;

USE BankDB;

CREATE TABLE Customers(

customer_id INT PRIMARY KEY,
customer_name VARCHAR(50)

);

CREATE TABLE Accounts(

account_id INT PRIMARY KEY,

customer_id INT,

balance DECIMAL(12,2),

FOREIGN KEY(customer_id)
REFERENCES Customers(customer_id)

);

CREATE TABLE Transactions(

transaction_id INT PRIMARY KEY,

account_id INT,

amount DECIMAL(10,2),

transaction_date DATE,

FOREIGN KEY(account_id)
REFERENCES Accounts(account_id)

);