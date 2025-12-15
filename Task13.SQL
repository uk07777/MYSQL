-- You are helping manage a small bookstore’s online database. The main table is called books, and there's another table for bestsellers named bestsellers. Both tables have these columns:
-- id (number)
-- title (text)
-- author (text)
-- genre (text)
-- price (decimal)
-- copies_sold (number)
-- Your tasks:
-- Add the following 3 books into the books table:
-- (1, 'The Silent Patient', 'Alex Michaelides', 'Thriller', 399.00, 1200)
-- (2, 'Atomic Habits', 'James Clear', 'Self-help', 499.00, 2000)
-- (3, 'The Psychology of Money', 'Morgan Housel', 'Finance', 350.00, 1800)
-- Add the following 2 books into the bestsellers table:
-- (4, 'Ikigai', 'Francesc Miralles', 'Philosophy', 300.00, 2500)
-- (5, 'Think Like a Monk', 'Jay Shetty', 'Self-help', 450.00, 2200)
-- Show the list of all books from both tables, displaying only the title and author.
-- Display all books from the books table where the price is greater than 400.
-- Show the average price of books in the books table.
-- Display the number of books in the books table using a count.
-- Show the title and author from books table with aliases Book Title and Written By.

-- 1. Add 3 books to the books table
INSERT INTO books (id, title, author, genre, price, copies_sold) VALUES
(1, 'The Silent Patient', 'Alex Michaelides', 'Thriller', 399.00, 1200),
(2, 'Atomic Habits', 'James Clear', 'Self-help', 499.00, 2000),
(3, 'The Psychology of Money', 'Morgan Housel', 'Finance', 350.00, 1800);

-- 2. Add 2 books to the bestsellers table
INSERT INTO bestsellers (id, title, author, genre, price, copies_sold) VALUES
(4, 'Ikigai', 'Francesc Miralles', 'Philosophy', 300.00, 2500),
(5, 'Think Like a Monk', 'Jay Shetty', 'Self-help', 450.00, 2200);

-- 3. Show the list of all books from both tables, displaying only the title and author
SELECT title, author FROM books
UNION ALL
SELECT title, author FROM bestsellers;

-- 4. Display all books from the books table where the price is greater than 400
SELECT * FROM books
WHERE price > 400;

-- 5. Show the average price of books in the books table
SELECT AVG(price) AS average_price FROM books;

-- 6. Display the number of books in the books table using a count
SELECT COUNT(*) AS book_count FROM books;

-- 7. Show the title and author from books table with aliases Book Title and Written By
SELECT title AS 'Book Title', author AS 'Written By' FROM books;
