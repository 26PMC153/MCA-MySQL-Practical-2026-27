USE library_db;

SHOW TABLES;


-- LIBRARY DATABASE SETUP
CREATE DATABASE IF NOT EXISTS library_db;
USE library_db;

-- Create book table
CREATE TABLE IF NOT EXISTS book (
    book_id INT PRIMARY KEY AUTO_INCREMENT,
    title VARCHAR(100) NOT NULL,
    isbn VARCHAR(20) UNIQUE,
    price DECIMAL(8,2) CHECK (price > 0),
    publication_year INT CHECK (publication_year >= 1900)
);

-- Create member table
CREATE TABLE IF NOT EXISTS member (
    member_id INT PRIMARY KEY AUTO_INCREMENT,
    member_name VARCHAR(100) NOT NULL,
    email VARCHAR(100) UNIQUE,
    membership_type VARCHAR(30) DEFAULT 'Regular',
    age INT CHECK (age >= 18)
);

-- Q19: Integrated challenge

USE library_db;

-- 1. List all tables
SHOW TABLES;

-- 2. Display book structure
DESCRIBE book;

-- Display member structure
DESCRIBE member;

-- 3. Create index on book title
CREATE INDEX idx_book_title
ON book(title);

-- 4. Add publisher column
ALTER TABLE book
ADD COLUMN publisher VARCHAR(80);

-- 5. Rename publisher to publisher_name
ALTER TABLE book
RENAME COLUMN publisher TO publisher_name;

-- 6. Display final book structure
DESCRIBE book;


-- Q20: Reset book table


-- Remove all records and reset AUTO_INCREMENT
TRUNCATE TABLE book;

-- Verify the table is empty
SELECT COUNT(*) AS total_records
FROM book;

-- Expected output:
-- total_records = 0

-- AUTO_INCREMENT is automatically reset to 1.
-- Table structure and indexes are preserved.
##Q21 :
##1. It preserves existing records in the table while making structural changes.
##2. It avoids unnecessarily deleting and recreating indexes, constraints and relationships.
#One situation where DROP TABLE is acceptable:
#When a temporary testing table is no longer needed and its data and structure can safely be deleted.
