CREATE DATABASE ECommerceDB;

USE ECommerceDB;

CREATE TABLE Customers(

customer_id INT PRIMARY KEY,
name VARCHAR(50)

);

CREATE TABLE Products(

product_id INT PRIMARY KEY,
product_name VARCHAR(100),
price DECIMAL(10,2)

);

CREATE TABLE Orders(

order_id INT PRIMARY KEY,
customer_id INT,

FOREIGN KEY(customer_id)
REFERENCES Customers(customer_id)

);