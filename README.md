Module 5: SQL & Database

Use Case: Customer Order Tracking System

Question: You are managing the database for an online retail store. Customer details and order records are stored in two separate tables linked by a foreign key (CustomerID). Write SQL queries to generate customer activity reports.

Given Database Schema:

Customers Table CustomerID (PK) CustomerName City 1 Arjun Salem 2 Priya Erode 3 Karthik Salem 4 Divya Rasipuram

Orders Table OrderID (PK) CustomerID (FK) OrderDate Amount 101 1 2026-11-10 2500.00 102 1 2026-11-15 1200.00 103 2 2026-11-18 4500.00 104 4 2026-12-01 800.00

(Note: Karthik with CustomerID = 3 has not placed any orders yet.)

Requirements: Write SQL queries to solve the following three tasks:

Active Orders (INNER JOIN): Retrieve a list of all orders that have been placed, displaying the OrderID, CustomerName, City, and Amount.
Inactive Customers (LEFT JOIN): Find all customers who have never placed an order so the marketing team can send them a welcome discount.
Customer Spending Summary (LEFT JOIN + GROUP BY): Display every customer's name alongside their total number of orders and total amount spent. Ensure customers with zero orders show 0 instead of NULL.
