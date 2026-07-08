-- 1. Create the Authors table
CREATE TABLE Authors (
    author_id INT PRIMARY KEY,
    author_name VARCHAR(100)
);

-- 2. Create the Books table (Related to Authors)
CREATE TABLE Books (
    book_id INT PRIMARY KEY,
    title VARCHAR(100),
    price DECIMAL(10, 2),
    author_id INT,
    FOREIGN KEY (author_id) REFERENCES Authors(author_id)
);

-- Insert some data
INSERT INTO Authors VALUES (1, 'J.K. Rowling'), (2, 'George R.R. Martin'), (3, 'Stephen King');
INSERT INTO Books VALUES (101, 'Harry Potter', 25.00, 1), (102, 'Game of Thrones', 30.00, 2), (103, 'The Shining', 20.00, 3), (104, 'It', 22.00, 3);