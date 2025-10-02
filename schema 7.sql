USE library_db; 
-- 1. Simple View: List all books with their publisher name
CREATE VIEW book_with_publisher AS
SELECT b.title, b.published_year, p.name AS publisher
FROM book b
JOIN publisher p ON b.publisher_id = p.publisher_id;

-- Usage:
SELECT * FROM book_with_publisher;

-----------------------------------------------------

-- 2. Complex View: Books with category and publisher
CREATE VIEW book_details AS
SELECT b.title, b.published_year, c.name AS category, p.name AS publisher
FROM book b
JOIN category c ON b.category_id = c.category_id
JOIN publisher p ON b.publisher_id = p.publisher_id;

-- Usage:
SELECT * FROM book_details WHERE category = 'Programming';

-----------------------------------------------------

-- 3. View with Aggregation: Count of books per category
CREATE VIEW books_per_category AS
SELECT c.name AS category, COUNT(b.book_id) AS total_books
FROM category c
LEFT JOIN book b ON c.category_id = b.category_id
GROUP BY c.name;

-- Usage:
SELECT * FROM books_per_category;

-----------------------------------------------------

-- 4. Updatable View (if allowed)
CREATE VIEW recent_books AS
SELECT book_id, title, published_year
FROM book
WHERE published_year >= 2020
WITH CHECK OPTION;   -- Ensures updates follow the condition

-- Usage:
UPDATE recent_books SET title = 'Updated Title' WHERE book_id = 1;
