Library Management System – Relational Database (MySQL)
Overview

This project implements a Library Management System using MySQL.
It is designed to store and manage information about books, categories, authors, library members, librarians, and borrowing records.

The database schema demonstrates the use of:

Well-structured relational tables

Primary & Foreign Keys

NOT NULL, UNIQUE, and CHECK constraints

One-to-One, One-to-Many, and Many-to-Many relationships

Objectives

To design and implement a full-featured relational database.

To apply real-world database concepts like constraints and relationships.

To provide a foundation for future integration into a library management application.

Database Schema
Tables Created

categories – Stores book categories (e.g., Fiction, Science).

authors – Stores author details.

books – Stores book information including ISBN, title, and copies.

book_authors – Junction table for Many-to-Many relationship between books & authors.

members – Stores library members’ details.

borrowings – Tracks borrowing records for each member and book.

librarians – Stores librarian details.

Relationships

One-to-Many

categories → books (a category has many books)

members → borrowings (a member can have many borrowings)

Many-to-Many

books ↔ authors via book_authors

One-to-One (optional extension)

members ↔ member_profiles (not included in this version but possible to add).

Constraints

PRIMARY KEY – Ensures unique row identification.

FOREIGN KEY – Enforces referential integrity between related tables.

NOT NULL – Prevents missing required data (e.g., book title).

UNIQUE – Enforces unique values (e.g., ISBN, category name, member email).

CHECK – Ensures valid data (e.g., available_copies ≥ 0).

How to Run

Open MySQL Workbench or MySQL CLI.

Import and run the library.sql file.

Use the database:

USE library;
SHOW TABLES;


Start inserting data and running queries.

Deliverables Covered

Real-world use case: Library Management System

Well-structured tables

Constraints (PRIMARY KEY, FOREIGN KEY, NOT NULL, UNIQUE, CHECK)

Relationships (1:N, M:N, optional 1:1)

SQL implementation (.sql file with all CREATE statements)

Notes

ISBN ensures each book is uniquely identified, even with same titles.

Borrowing system tracks which member has which book, with due dates.

The schema can be extended to include fines, reservations, or digital copies.
