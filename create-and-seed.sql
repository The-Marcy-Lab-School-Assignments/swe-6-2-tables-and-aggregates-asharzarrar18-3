-- create-and-seed.sql
-- Design and seed a table for ONE of the following scenarios:
--   E. A bookstore inventory
--      Suggested columns: title, author, genre, price, pages, in_stock
--
-- Requirements:
--   [ ] Creates a new database with an appropriate name
--   [ ] Connects to the database after creating it
--   [ ] Creates a new table with an appropriate name
--   [ ] The seed file can be executed multiple times without causing errors related to the database and/or table already existing
--   [ ] The table has a primary key column with unique, auto-generated, and sequential values
--   [ ] The table has at least 5 additional columns beyond the primary key
--   [ ] The table has at least 3 different data types used
--   [ ] The table has at least one `NOT NULL` constraint
--   [ ] The table has at least one `DEFAULT` value
--   [ ] The table has at least one `UNIQUE` constraint
--   [ ] The table has at least 8 rows of seed data inserted

-- ============================================================
-- Step 1: Create the database
-- ============================================================
CREATE DATABASE bookstore_inventory_db;

\connect bookstore_inventory_db

-- ============================================================
-- Step 2: Create the table
-- ============================================================

CREATE TABLE IF NOT EXISTS books (
    id SERIAL PRIMARY KEY,
    title VARCHAR(150) NOT NULL UNIQUE,
    author VARCHAR(100) NOT NULL,
    genre VARCHAR(50) NOT NULL,
    price NUMERIC(6,2) NOT NULL DEFAULT 0.00,
    pages INTEGER NOT NULL,
    in_stock BOOLEAN NOT NULL DEFAULT true
);

-- ============================================================
-- Step 3: Insert seed data (at least 8 rows)
-- ============================================================
INSERT INTO books (title, author, genre, price, pages, in_stock)
VALUES
    ('The Great Gatsby', 'F. Scott Fitzgerald', 'Classic', 10.99, 180, true),
    ('1984', 'George Orwell', 'Dystopian', 9.99, 328, true),
    ('To Kill a Mockingbird', 'Harper Lee', 'Classic', 12.50, 281, true),
    ('The Hobbit', 'J.R.R. Tolkien', 'Fantasy', 14.25, 310, true),
    ('Dune', 'Frank Herbert', 'Science Fiction', 15.99, 412, false),
    ('Pride and Prejudice', 'Jane Austen', 'Romance', 8.75, 279, true),
    ('The Catcher in the Rye', 'J.D. Salinger', 'Fiction', 11.40, 214, true),
    ('Brave New World', 'Aldous Huxley', 'Dystopian', 13.20, 268, false)
ON CONFLICT (title) DO NOTHING;