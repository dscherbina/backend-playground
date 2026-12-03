-- Завдання 1.1: створення бази даних library_db 
CREATE DATABASE library_db;

-- Завдання 1.2: створення таблиць genres та authors
CREATE TABLE genres (
    genre_id SERIAL PRIMARY KEY,
    genre_name VARCHAR(50) NOT NULL UNIQUE
);


CREATE TABLE authors (
    author_id SERIAL PRIMARY KEY,
    first_name VARCHAR(80) NOT NULL,
    last_name VARCHAR(80) NOT NULL,
    birth_year SMALLINT CHECK (birth_year > 0),
    country VARCHAR(60) DEFAULT 'Невідомо'
);


-- Завдання 1.3: створення таблиці books із обов'язковими зовнішніми ключами
CREATE TABLE books (
    book_id SERIAL PRIMARY KEY,
    title VARCHAR(200) NOT NULL,
    author_id INTEGER NOT NULL REFERENCES authors(author_id),
    genre_id INTEGER NOT NULL REFERENCES genres(genre_id),
    published_year SMALLINT NOT NULL,
    total_copies INTEGER DEFAULT 1 CHECK (total_copies >= 0),
    available_copies INTEGER DEFAULT 1 CHECK (available_copies >= 0)
);


-- Завдання 1.4: створення таблиць users, borrowings та reviews
CREATE TABLE users (
    user_id SERIAL PRIMARY KEY,
    username VARCHAR(50) NOT NULL UNIQUE,
    email VARCHAR(120) NOT NULL UNIQUE,
    registered_at DATE DEFAULT CURRENT_DATE,
    is_active BOOLEAN DEFAULT TRUE
);


CREATE TABLE borrowings (
    borrowing_id SERIAL PRIMARY KEY,
    user_id INTEGER REFERENCES users(user_id),
    book_id INTEGER REFERENCES books(book_id),
    borrowed_at DATE NOT NULL,
    due_date DATE NOT NULL,
    returned_at DATE
);


CREATE TABLE reviews (
    review_id SERIAL PRIMARY KEY,
    user_id INTEGER REFERENCES users(user_id),
    book_id INTEGER REFERENCES books(book_id),
    rating SMALLINT CHECK (rating BETWEEN 1 AND 5),
    comment_text TEXT,
    reviewed_at DATE DEFAULT CURRENT_DATE
);


-- Завдання 1.5: перевірка структури бази даних
-- Список усіх таблиць
SELECT table_name
FROM information_schema.tables
WHERE table_schema = 'public'
ORDER BY table_name;


-- Колонки, типи, обмеження NULL та значення за замовчуванням для кожної таблиці
SELECT table_name, column_name, data_type, is_nullable, column_default
FROM information_schema.columns
WHERE table_schema = 'public'
ORDER BY table_name, ordinal_position;


-- Завдання 1.6: зміна таблиць 
ALTER TABLE books ADD COLUMN description TEXT;
ALTER TABLE users ADD COLUMN phone VARCHAR(20) DEFAULT NULL;


-- Завдання 2.1: вставка жанрів
INSERT INTO genres (genre_name) VALUES
('Фантастика'),
('Детектив'),
('Роман'),
('Наукова фантастика'),
('Біографія'),
('Пригоди');


-- Завдання 2.2: вставка авторів
INSERT INTO authors (first_name, last_name, birth_year, country) VALUES
('Іван', 'Франко', 1856, 'Україна'),
('Ліна', 'Костенко', 1930, 'Україна'),
('Джордж', 'Орвелл', 1903, 'Велика Британія'),
('Агата', 'Крісті', 1890, 'Велика Британія'),
('Айзек', 'Азімов', 1920, 'США'),
('Маркус', 'Зузак', 1975, 'Австралія');


-- Завдання 2.3: вставка книг
INSERT INTO books (title, author_id, genre_id, published_year, total_copies, available_copies) VALUES
('Захар Беркут', 1, 3, 1883, 3, 3),
('Мойсей', 1, 3, 1905, 2, 2),
('Маруся Чурай', 2, 3, 1979, 4, 3),
('Інкрустації', 2, 3, 1977, 2, 2),
('1984', 3, 1, 1949, 5, 4),
('Скотоферма', 3, 1, 1945, 3, 3),
('Вбивство Роджера Екроїда', 4, 2, 1926, 4, 4),
('Десять негренят', 4, 2, 1939, 3, 2),
('Я, Робот', 5, 4, 1950, 2, 2),
('Фундація', 5, 4, 1951, 3, 2),
('Крадійка книжок', 6, 3, 2005, 5, 4),
('Посланець', 6, 3, 2002, 2, 2);


-- Завдання 2.4: вставка користувачів (один із них неактивний)
INSERT INTO users (username, email, registered_at, is_active) VALUES
('olena_koval', 'olena@example.com', '2024-01-10', TRUE),
('mykola_p', 'mykola@example.com', '2024-02-15', TRUE),
('sophia_v', 'sophia@example.com', '2024-03-20', TRUE),
('andriy_m', 'andriy@example.com', '2024-04-05', TRUE),
('banned_user', 'banned@example.com', '2024-05-01', FALSE);


-- Завдання 2.5: вставка позичень та відгуків
INSERT INTO borrowings (user_id, book_id, borrowed_at, due_date, returned_at) VALUES
(1, 5, '2025-01-10', '2025-01-24', '2025-01-22'), -- повернуто вчасно
(2, 8, '2025-02-01', '2025-02-15', '2025-02-14'), -- повернуто вчасно
(3, 11, '2025-03-05', '2025-03-19', '2025-03-20'), -- повернуто із затримкою
(1, 10, '2025-04-01', '2025-04-15', NULL), -- прострочено
(2, 3, '2025-04-10', '2025-04-24', NULL), -- прострочено
(3, 1, '2025-05-01', '2025-05-15', NULL), -- активне
(4, 5, '2025-05-05', '2025-05-19', NULL), -- активне
(1, 7, '2025-05-08', '2025-05-22', NULL); -- активне

-- Відгуки
INSERT INTO reviews (user_id, book_id, rating, comment_text, reviewed_at) VALUES
(1, 5, 5, 'Геніальна антиутопія!', '2025-01-23'),
(2, 8, 4, 'Класичний детектив — несподіваний фінал.', '2025-02-15'),
(3, 11, 5, 'Неймовірна книга, зворушила до сліз.', '2025-03-21'),
(4, 5, 4, 'Обов''язково до прочитання кожному.', '2025-05-06'),
(1, 7, 3, 'Непогано, але очікував більшого.', '2025-05-09'),
(2, 3, 5, 'Шедевр української літератури!', '2025-04-12'),
(3, 1, 1, 'Не мій жанр, важко читати.', '2025-05-02');


-- Завдання 2.6: оновлення та видалення
UPDATE books
SET available_copies = total_copies - (
    SELECT COUNT(*)
    FROM borrowings
    WHERE borrowings.book_id = books.book_id
      AND borrowings.returned_at IS NULL
);

-- Видаляємо відгук із рейтингом 1
DELETE FROM reviews WHERE rating = 1;

-- Блокуємо одного користувача
UPDATE users SET is_active = FALSE WHERE user_id = 4;

-- Завдання 3.1: список усіх книг (назва, рік, доступні примірники), від найновіших до найстаріших
SELECT title, published_year, available_copies
FROM books
ORDER BY published_year DESC;


-- Завдання 3.2: імена та email усіх активних користувачів
SELECT username, email
FROM users
WHERE is_active = TRUE;


-- Завдання 3.3: усі книги жанру 'Фантастика'
SELECT b.title, b.published_year
FROM books b
JOIN genres g ON g.genre_id = b.genre_id
WHERE g.genre_name = 'Фантастика';


-- Завдання 3.4: поточні (активні) позичення
SELECT user_id, book_id, due_date
FROM borrowings
WHERE returned_at IS NULL;


-- Завдання 3.5: книги з повним іменем автора в одному стовпці та назвою жанру
SELECT b.title,
       CONCAT(a.first_name, ' ', a.last_name) AS author_name,
       g.genre_name
FROM books b
JOIN authors a ON a.author_id = b.author_id
JOIN genres g ON g.genre_id = b.genre_id;


-- Завдання 3.6: хто що позичив, відсортовано за датою позичення
SELECT u.username, b.title, br.borrowed_at, br.due_date
FROM borrowings br
JOIN users u ON u.user_id = br.user_id
JOIN books b ON b.book_id = br.book_id
ORDER BY br.borrowed_at;


-- Завдання 3.7: відгуки з рейтингом 4 або 5 з деталями
SELECT u.username, b.title, r.rating, r.comment_text
FROM reviews r
JOIN users u ON u.user_id = r.user_id
JOIN books b ON b.book_id = r.book_id
WHERE r.rating >= 4;


-- Завдання 3.8: прострочені повернення та кількість днів прострочення
SELECT u.username, b.title, CURRENT_DATE - br.due_date AS days_overdue
FROM borrowings br
JOIN users u ON u.user_id = br.user_id
JOIN books b ON b.book_id = br.book_id
WHERE br.due_date < CURRENT_DATE
  AND br.returned_at IS NULL;


-- Завдання 3.9: кількість книг по жанрах (лише жанри, де є хоча б 2 книги)
SELECT g.genre_name, COUNT(*) AS books_count
FROM books b
JOIN genres g ON g.genre_id = b.genre_id
GROUP BY g.genre_id, g.genre_name
HAVING COUNT(*) >= 2
ORDER BY books_count DESC;


-- Завдання 3.10: середній рейтинг книг (лише книги з відгуками), за спаданням
SELECT b.title, ROUND(AVG(r.rating)::numeric, 1) AS avg_rating
FROM books b
JOIN reviews r ON r.book_id = b.book_id
GROUP BY b.book_id, b.title
HAVING COUNT(*) > 0
ORDER BY avg_rating DESC;


-- Завдання 3.11: топ-3 найактивніших читачів
SELECT u.username, COUNT(*) AS borrowings_count
FROM borrowings br
JOIN users u ON u.user_id = br.user_id
GROUP BY u.user_id, u.username
ORDER BY borrowings_count DESC, u.username
LIMIT 3;


-- Завдання 3.12: автори, чиї книги жодного разу не отримали відгуку
SELECT a.first_name, a.last_name
FROM authors a
WHERE NOT EXISTS (
    SELECT 1
    FROM books b
    JOIN reviews r ON r.book_id = b.book_id
    WHERE b.author_id = a.author_id
);


-- Завдання 3.13: книги, доступні для позичення, із середнім рейтингом
SELECT b.title,
       CONCAT(a.first_name, ' ', a.last_name) AS author_name,
       g.genre_name,
       b.available_copies,
       COALESCE(ROUND(AVG(r.rating)::numeric, 1)::text, 'Без відгуків') AS avg_rating
FROM books b
JOIN authors a ON a.author_id = b.author_id
JOIN genres g ON g.genre_id = b.genre_id
LEFT JOIN reviews r ON r.book_id = b.book_id
WHERE b.available_copies > 0
GROUP BY b.book_id, a.author_id, g.genre_id
ORDER BY b.title;


-- Завдання 3.14: статистика позичень по місяцях (рік і місяць), хронологічно
SELECT TO_CHAR(borrowed_at, 'YYYY-MM') AS month, COUNT(*) AS borrowings_count
FROM borrowings
GROUP BY TO_CHAR(borrowed_at, 'YYYY-MM')
ORDER BY month;


-- Завдання Б.1: книги, середній рейтинг яких вищий за середній рейтинг усіх відгуків
SELECT b.title, ROUND(AVG(r.rating)::numeric, 1) AS avg_rating
FROM books b
JOIN reviews r ON r.book_id = b.book_id
GROUP BY b.book_id, b.title
HAVING AVG(r.rating) > (SELECT AVG(rating) FROM reviews)
ORDER BY avg_rating DESC;


-- Завдання Б.2: транзакція оформлення позичення
BEGIN;

WITH reserved AS (
    UPDATE books
    SET available_copies = available_copies - 1
    WHERE book_id = 2 AND available_copies > 0
    RETURNING book_id
)
INSERT INTO borrowings (user_id, book_id, borrowed_at, due_date)
SELECT 2, book_id, CURRENT_DATE, CURRENT_DATE + 14
FROM reserved;

COMMIT;
