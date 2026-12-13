CREATE TABLE IF NOT EXISTS books (
    id INT AUTO_INCREMENT PRIMARY KEY,
    title VARCHAR(255) NOT NULL,
    author VARCHAR(150) NOT NULL,
    price DECIMAL(10,2) NOT NULL
);

INSERT INTO books (title, author, price)
SELECT 'Clean Code', 'Robert C. Martin', 250000
WHERE NOT EXISTS (SELECT 1 FROM books LIMIT 1);

INSERT INTO books (title, author, price)
SELECT 'Designing Data-Intensive Applications', 'Martin Kleppmann', 380000
WHERE (SELECT COUNT(*) FROM books) = 1;
