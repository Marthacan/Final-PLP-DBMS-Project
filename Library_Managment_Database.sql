-- Library Database Schema

DROP DATABASE IF EXISTS library_db; -- If the database already existed ,it will be deleted
CREATE DATABASE library_db
  DEFAULT CHARACTER SET utf8mb4  -- Here I set the MySQL to  store and compare text in the database with the modern version of UTF-8 that supports all Unicode characters, including emojis
  DEFAULT COLLATE utf8mb4_unicode_ci; -- I set the text ti be case-insensitive such that "book" = "BoOK"

USE library_db;

-- Categories (One category : Many books)
CREATE TABLE categories (
    id INT AUTO_INCREMENT PRIMARY KEY, -- The id is set to auto increase
    name VARCHAR(100) NOT NULL UNIQUE,  -- The name of the category is unique
    description TEXT
) ENGINE=InnoDB; -- This is a astorage engine is the internal way a table is stored, managed, and accessed in mysql

-- Authors
CREATE TABLE authors (
    id INT AUTO_INCREMENT PRIMARY KEY,
    first_name VARCHAR(50) NOT NULL, -- This field can not be empty
    last_name VARCHAR(50) NOT NULL, -- Also this field cannot be empty
    email VARCHAR(255) UNIQUE
) ENGINE=InnoDB;

-- Books
CREATE TABLE books (
    id INT AUTO_INCREMENT PRIMARY KEY,
    title VARCHAR(200) NOT NULL,
    isbn VARCHAR(20) NOT NULL UNIQUE, -- isbn stands for International Standard Book Number, it is like a fingerprint for every published book and so it cannot be shared.
    publication_year YEAR,
    category_id INT,
    available_copies INT NOT NULL DEFAULT 1 CHECK (available_copies >= 0),  -- Here, DEFAULT 1 means if no value is provided during insertion, the database will automatically set it to 1 and (available_copies >= 0) is a constraint that enforces a rule: the number of available copies can never be negative.
    total_copies INT NOT NULL DEFAULT 1 CHECK (total_copies > 0),
    FOREIGN KEY (category_id) REFERENCES categories(id)
        ON DELETE SET NULL -- here ,if parent is deleted, child foreign key becomes NULL. So in this case if category_id is deleted in the category table,in the books table,it will be null.
        ON UPDATE CASCADE -- Here, if parent key changes, child key updates too.
) ENGINE=InnoDB;

-- Book_Authors (Many-to-Many between books and authors)
CREATE TABLE book_authors (
    book_id INT NOT NULL,
    author_id INT NOT NULL,
    PRIMARY KEY (book_id, author_id),
    FOREIGN KEY (book_id) REFERENCES books(id)
        ON DELETE CASCADE
        ON UPDATE CASCADE,
    FOREIGN KEY (author_id) REFERENCES authors(id)
        ON DELETE CASCADE
        ON UPDATE CASCADE
) ENGINE=InnoDB;

-- Members
CREATE TABLE members (
    id INT AUTO_INCREMENT PRIMARY KEY,
    first_name VARCHAR(50) NOT NULL,
    last_name VARCHAR(50) NOT NULL,
    email VARCHAR(255) UNIQUE,
    phone VARCHAR(20),
    address VARCHAR(255),
    membership_date DATE NOT NULL DEFAULT (CURRENT_DATE)
) ENGINE=InnoDB;

-- Borrowings / Loans (track borrowed books)
CREATE TABLE borrowings (
    id INT AUTO_INCREMENT PRIMARY KEY,
    member_id INT NOT NULL,
    book_id INT NOT NULL,
    borrow_date DATE NOT NULL DEFAULT (CURRENT_DATE),
    due_date DATE NOT NULL,
    return_date DATE,
    FOREIGN KEY (member_id) REFERENCES members(id)
        ON DELETE CASCADE
        ON UPDATE CASCADE,
    FOREIGN KEY (book_id) REFERENCES books(id)
        ON DELETE CASCADE
        ON UPDATE CASCADE,
    UNIQUE KEY unique_borrow (member_id, book_id, borrow_date)
) ENGINE=InnoDB;

-- Librarians (optional)
CREATE TABLE librarians (
    id INT AUTO_INCREMENT PRIMARY KEY,
    first_name VARCHAR(50) NOT NULL,
    last_name VARCHAR(50) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    hire_date DATE NOT NULL
) ENGINE=InnoDB;
