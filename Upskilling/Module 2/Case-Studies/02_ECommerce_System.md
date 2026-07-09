# E-Commerce Database Case Study

## Problem Statement

Design an online shopping system.

------------------------------------------------

## Tables

Customers

customer_id
name
email

------------------------------------------------

Products

product_id
product_name
price
stock

------------------------------------------------

Orders

order_id
customer_id
order_date

------------------------------------------------

OrderItems

item_id
order_id
product_id
quantity

------------------------------------------------

Payments

payment_id
order_id
amount

------------------------------------------------

## Relationships

Customer -> Orders

1 : Many

Order -> OrderItems

1 : Many

Product -> OrderItems

1 : Many

Order -> Payment

1 : 1

------------------------------------------------

## Important Queries

Top Customers

Most Ordered Product

Revenue By Product

Monthly Sales

Cart Analysis

Abandoned Orders