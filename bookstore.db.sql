BEGIN TRANSACTION;
CREATE TABLE IF NOT EXISTS Authors (
    author_id INT PRIMARY KEY,
    author_name VARCHAR(100)
);
CREATE TABLE IF NOT EXISTS Books (
    book_id INT PRIMARY KEY,
    title VARCHAR(100),
    price DECIMAL(10, 2),
    author_id INT,
    FOREIGN KEY (author_id) REFERENCES Authors(author_id)
);
CREATE TABLE IF NOT EXISTS Sales (
    Sale_ID INT PRIMARY KEY,
    book_id INT,
    Quantity INT,
    SaleDate DATE,
    FOREIGN KEY (book_id) REFERENCES Books(book_id)
);
INSERT INTO "Authors" ("author_id","author_name") VALUES (1,'J.K. Rowling'),
 (2,'George R.R. Martin'),
 (3,'Stephen King'),
 (4,'Brandon Sanderson'),
 (5,'Agatha Christie'),
 (6,'Ernest Hemingway'),
 (7,'Andy Weir'),
 (8,'Neal Stephenson'),
 (9,'Oscar Wilde'),
 (10,'Jane Austen'),
 (11,'George Orwell'),
 (12,'Virginia Woolf');
INSERT INTO "Books" ("book_id","title","price","author_id") VALUES (101,'Harry Potter',25,1),
 (102,'Game of Thrones',30,2),
 (103,'The Shining',20,3),
 (104,'It',22,3),
 (105,'Limited Edition Horror',75,3),
 (106,'The Way of Kings',60,4),
 (107,'Murder on the Orient Express',15,5),
 (108,'Project Hail Mary',70,7),
 (109,'Snow Crash',65,8),
 (110,'The Picture of Dorian Gray',12.5,9),
 (111,'Pride and Prejudice',15,10),
 (112,'1984',20,11),
 (113,'Animal Farm',12,11),
 (114,'To the Lighthouse',18.5,12);
INSERT INTO "Sales" ("Sale_ID","book_id","Quantity","SaleDate") VALUES (501,101,5,'2026-01-01'),
 (502,102,2,'2026-01-02'),
 (503,103,10,'2026-01-03'),
 (504,104,4,'2026-01-04'),
 (505,106,3,'2026-01-15'),
 (506,107,10,'2026-01-16'),
 (507,108,5,'2026-01-17'),
 (508,109,2,'2026-01-18'),
 (509,110,20,'2026-01-19'),
 (510,111,2,'2026-02-01'),
 (511,111,5,'2026-02-03'),
 (512,112,1,'2026-02-01'),
 (513,112,3,'2026-02-02'),
 (514,112,2,'2026-02-05'),
 (515,113,10,'2026-02-04'),
 (516,114,1,'2026-02-05'),
 (517,114,4,'2026-02-06'),
 (518,111,3,'2026-02-08'),
 (519,111,1,'2026-02-10'),
 (520,112,4,'2026-02-07'),
 (521,112,2,'2026-02-09'),
 (522,113,5,'2026-02-08'),
 (523,113,8,'2026-02-11'),
 (524,114,2,'2026-02-07'),
 (525,114,6,'2026-02-12');
CREATE VIEW cheap_book_view AS 
SELECT title, price
FROM Books
WHERE price <20;
CREATE VIEW master_sales_report AS 
SELECT  a.author_name, 
        b.title, 
        s.Quantity,
		b.price,
       (s.Quantity * b.price) AS total_revenue,
	    s.SaleDate
FROM Authors a
JOIN Books b ON a.author_id = b.author_id
JOIN Sales s ON b.book_id = s.book_id;
COMMIT;
