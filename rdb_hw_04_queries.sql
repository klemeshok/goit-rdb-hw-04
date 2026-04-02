-- 1a. Створення бази даних (схеми) "LibraryManagement" та перемикання на неї
CREATE DATABASE IF NOT EXISTS LibraryManagement;
USE LibraryManagement;

-- 1b. Створення таблиці "authors"
CREATE TABLE authors (
    author_id INT AUTO_INCREMENT PRIMARY KEY,
    author_name VARCHAR(255)
);

-- 1c. Створення таблиці "genres"
CREATE TABLE genres (
    genre_id INT AUTO_INCREMENT PRIMARY KEY,
    genre_name VARCHAR(255)
);

-- 1d. Створення таблиці "books"
CREATE TABLE books (
    book_id INT AUTO_INCREMENT PRIMARY KEY,
    title VARCHAR(255),
    publication_year YEAR,
    author_id INT,
    genre_id INT,
    FOREIGN KEY (author_id) REFERENCES authors(author_id),
    FOREIGN KEY (genre_id) REFERENCES genres(genre_id)
);

-- 1e. Створення таблиці "users"
CREATE TABLE users (
    user_id INT AUTO_INCREMENT PRIMARY KEY,
    username VARCHAR(255),
    email VARCHAR(255)
);

-- 1f. Створення таблиці "borrowed_books"
CREATE TABLE borrowed_books (
    borrow_id INT AUTO_INCREMENT PRIMARY KEY,
    book_id INT,
    user_id INT,
    borrow_date DATE,
    return_date DATE,
    FOREIGN KEY (book_id) REFERENCES books(book_id),
    FOREIGN KEY (user_id) REFERENCES users(user_id)
);

-- 2a. Заповнення таблиці "authors" тестовими даними
INSERT INTO authors (author_name) VALUES 
('George Orwell'), 
('Agatha Christie');

-- 2b. Заповнення таблиці "genres" тестовими даними
INSERT INTO genres (genre_name) VALUES 
('Dystopian Fiction'), 
('Mystery');

-- 2c. Заповнення таблиці "books" тестовими даними
INSERT INTO books (title, publication_year, author_id, genre_id) VALUES 
('1984', 1949, 1, 1), 
('Murder on the Orient Express', 1934, 2, 2);

-- 2d. Заповнення таблиці "users" тестовими даними
INSERT INTO users (username, email) VALUES 
('reader_one', 'reader1@email.com'), 
('reader_two', 'reader2@email.com');

-- 2e. Заповнення таблиці "borrowed_books" тестовими даними
INSERT INTO borrowed_books (book_id, user_id, borrow_date, return_date) VALUES 
(1, 1, '2026-04-01', '2026-04-15'), 
(2, 2, '2026-04-02', NULL);

-- Перехід до бази даних mydb
USE mydb;

-- 3. Об'єднання всіх таблиць за допомогою INNER JOIN
SELECT *
-- ми тут свідомо не робимо аліаси, допускаючи дублювання назв колонок. бо саме завдання не дуже практичне, 
-- з чого ж тоді чекати результат, який можна використовувати на практиці?
FROM order_details od
INNER JOIN orders o ON od.order_id = o.id
INNER JOIN products p ON od.product_id = p.id
INNER JOIN customers c ON o.customer_id = c.id
INNER JOIN employees e ON o.employee_id = e.employee_id
INNER JOIN shippers sh ON o.shipper_id = sh.id
INNER JOIN suppliers su ON p.supplier_id = su.id
INNER JOIN categories cat ON p.category_id = cat.id;


-- 4.1. Визначення кількості рядків за допомогою COUNT
SELECT COUNT(*) AS total_rows
FROM order_details od
INNER JOIN orders o ON od.order_id = o.id
INNER JOIN products p ON od.product_id = p.id
INNER JOIN customers c ON o.customer_id = c.id
INNER JOIN employees e ON o.employee_id = e.employee_id
INNER JOIN shippers sh ON o.shipper_id = sh.id
INNER JOIN suppliers su ON p.supplier_id = su.id
INNER JOIN categories cat ON p.category_id = cat.id;


-- 4.2. Зміна INNER JOIN на LEFT & RIGHT JOIN
SELECT COUNT(*) AS total_rows_left
FROM order_details od
LEFT JOIN orders o ON od.order_id = o.id
LEFT JOIN products p ON od.product_id = p.id
RIGHT JOIN customers c ON o.customer_id = c.id
LEFT JOIN employees e ON o.employee_id = e.employee_id
LEFT JOIN shippers sh ON o.shipper_id = sh.id
LEFT JOIN suppliers su ON p.supplier_id = su.id
LEFT JOIN categories cat ON p.category_id = cat.id;

/*
Відповідь на питання 4.2: Що відбувається з кількістю рядків і чому?

При заміні INNER JOIN на LEFT JOIN (або RIGHT) кількість рядків може збільшитися 
або залишитися такою ж. INNER JOIN залишає лише ті рядки, які мають ідеальні 
відповідності в обох таблицях. Натомість LEFT JOIN гарантовано зберігає всі 
рядки з основної (лівої) таблиці, навіть якщо для них не знайшлося відповідників 
в інших таблицях (замість відсутніх даних просто підставляється NULL). Тому 
результат зовнішнього з'єднання ніколи не буває меншим за внутрішнє.
*/

-- 4.3 - 4.7. Фільтрація за employee_id, групування за категорією, підрахунок рядків 
-- та середньої кількості, фільтрація (AVG > 21), сортування та ліміт з відступом
SELECT 
    cat.name AS category_name, 
    COUNT(*) AS rows_count, 
    AVG(od.quantity) AS avg_quantity
FROM order_details od
INNER JOIN orders o ON od.order_id = o.id
INNER JOIN products p ON od.product_id = p.id
INNER JOIN customers c ON o.customer_id = c.id
INNER JOIN employees e ON o.employee_id = e.employee_id
INNER JOIN shippers sh ON o.shipper_id = sh.id
INNER JOIN suppliers su ON p.supplier_id = su.id
INNER JOIN categories cat ON p.category_id = cat.id
WHERE o.employee_id > 3 AND o.employee_id <= 10
GROUP BY cat.name
HAVING AVG(od.quantity) > 21
ORDER BY rows_count DESC
LIMIT 4 OFFSET 1;

