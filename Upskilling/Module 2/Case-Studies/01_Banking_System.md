# Banking Management System Case Study

## Problem Statement

Design a database for a bank that manages:

- Customers
- Accounts
- Transactions
- Loans
- Branches

------------------------------------------------

## Entities

Customer

customer_id (PK)
name
phone
address

------------------------------------------------

Account

account_id (PK)
customer_id (FK)
account_type
balance

------------------------------------------------

Transaction

transaction_id (PK)
account_id (FK)
transaction_type
amount
transaction_date

------------------------------------------------

Loan

loan_id (PK)
customer_id (FK)
loan_amount
interest_rate

------------------------------------------------

Branch

branch_id (PK)
branch_name
location

------------------------------------------------

## Relationships

Customer -> Account
1 : Many

Customer -> Loan
1 : Many

Account -> Transaction
1 : Many

Branch -> Account
1 : Many

------------------------------------------------

## Frequently Asked Queries

1. Total Balance Per Customer

2. Top 10 Customers

3. Loan Defaulters

4. Monthly Transactions

5. Branch Wise Revenue

------------------------------------------------

## ER Diagram

Customer
   |
Account
   |
Transaction

Customer
   |
Loan

Branch
   |
Account