# MySQL Introduction

## What is DBMS?

Database Management System stores and manages data.

Examples:

MySQL
Oracle
SQL Server
PostgreSQL

------------------------------------------------

## What is RDBMS?

Relational Database Management System.

Stores data in tables.

Example:

Students

+----+-------+
|ID  |Name   |
+----+-------+

------------------------------------------------

## Advantages

Data Security
Data Consistency
Reduced Redundancy
Backup and Recovery

------------------------------------------------

## MySQL Architecture

Client
|
Server
|
Database
|
Tables

------------------------------------------------

## Datatypes

INT
BIGINT
FLOAT
DOUBLE
CHAR
VARCHAR
TEXT
DATE
DATETIME
BOOLEAN

Example:

CREATE TABLE Student(
id INT,
name VARCHAR(50)
);