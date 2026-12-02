/*

Purpose:
Creates a Library database with Book and
Member tables to maintain library book
details and member information.

Constraints used:
1. PRIMARY KEY
2. AUTO_INCREMENT
3. NOT NULL
4. UNIQUE
5. CHECK
6. DEFAULT

Displays the created tables using SHOW TABLES
and checks their structures using DESCRIBE.
--------------------------------------------------
*/
CREATE DATABASE IF NOT EXISTS library_db;

USE library_db;

CREATE TABLE book
(
    book_id INT PRIMARY KEY AUTO_INCREMENT,

    title VARCHAR(100) NOT NULL,

    isbn VARCHAR(30) UNIQUE,

    price DECIMAL(10,2) CHECK (price > 0),

    publication_year INT CHECK (publication_year >= 1900)
);

CREATE TABLE member
(
    member_id INT PRIMARY KEY AUTO_INCREMENT,

    member_name VARCHAR(100) NOT NULL,

    email VARCHAR(100) UNIQUE,

    membership_type VARCHAR(30) DEFAULT 'Regular',

    age INT CHECK (age >= 18)
);

SHOW TABLES;

DESCRIBE book;

DESCRIBE member;