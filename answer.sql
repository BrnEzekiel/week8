

-- Create new database
CREATE DATABASE library_db;

USE library_db;

-- ---------------------------------------------------------
-- 1. Members (library users)
-- --------------------------------------------------------
CREATE TABLE members (
  member_id INT AUTO_INCREMENT PRIMARY KEY,
  first_name VARCHAR(100) NOT NULL,
  last_name VARCHAR(100) NOT NULL,
  email VARCHAR(150) NOT NULL UNIQUE,
  phone VARCHAR(30),
  date_joined DATE NOT NULL DEFAULT (CURRENT_DATE)
);

-- Insert Members
INSERT INTO members (first_name, last_name, email, phone) VALUES
('Alice', 'Kamau', 'alicekamau@gmail.com', '0712345678'),
('Brian', 'Otieno', 'brianotieno@gmail.com', '0729876543'),
('Caroline', 'Mwangi', 'carolinemwangi@gmail.com', '0734567891'),
('David', 'Mutua', 'davidmutua@gmail.com', '0741122334'),
('Evelyn', 'Njeri', 'evelynnjeri@gmail.com', '0759988776'),
('Francis', 'Muriuki', 'francismuriuki@gmail.com', '0765544332'),
('Grace', 'Wambui', 'gracewambui@gmail.com', '0776677889'),
('Henry', 'Maina', 'henrymaina@gmail.com', '0782233445'),
('Irene', 'Chebet', 'irenechebet@gmail.com', '0795566778'),
('James', 'Omondi', 'jamesomondi@gmail.com', '0704455667');

-- ---------------------------------------------------------
-- 2. Authors
-- ---------------------------------------------------------
CREATE TABLE authors (
  author_id INT AUTO_INCREMENT PRIMARY KEY,
  first_name VARCHAR(100) NOT NULL,
  last_name VARCHAR(100) NOT NULL,
  UNIQUE KEY (first_name, last_name) -- prevents exact duplicates
);

-- Insert Authors
INSERT INTO authors (first_name, last_name) VALUES
('Ngugi', 'wa Thiong\'o'),
('Chinua', 'Achebe'),
('Margaret', 'Atwood'),
('Joanne', 'Rowling'),
('George', 'Orwell'),
('Jane', 'Austen'),
('Ernest', 'Hemingway'),
('Mark', 'Twain'),
('Harper', 'Lee'),
('Francis', 'Fitzgerald');

-- ---------------------------------------------------------
-- 3. Books
-- ---------------------------------------------------------
CREATE TABLE books (
  book_id INT AUTO_INCREMENT PRIMARY KEY,
  title VARCHAR(255) NOT NULL,
  isbn VARCHAR(20) NOT NULL UNIQUE,
  published_year YEAR,
  copies_available INT NOT NULL CHECK (copies_available >= 0)
);

-- Insert Books
INSERT INTO books (title, isbn, published_year, copies_available) VALUES
('The River Between', '978000000001', 1965, 5),
('Things Fall Apart', '978000000002', 1958, 3),
('The Handmaid\'s Tale', '978000000003', 1985, 4),
('Harry Potter and the Sorcerer\'s Stone', '978000000004', 1997, 10),
('1984', '978000000005', 1949, 6),
('Pride and Prejudice', '978000000006', 1813, 8),
('The Old Man and the Sea', '978000000007', 1952, 7),
('Adventures of Huckleberry Finn', '978000000008', 1884, 2),
('To Kill a Mockingbird', '978000000009', 1960, 5),
('The Great Gatsby', '978000000010', 1925, 4);



-- ---------------------------------------------------------
-- 4. Book-Authors (Many-to-Many: a book can have many authors)
-- ---------------------------------------------------------
CREATE TABLE book_authors (
  book_id INT NOT NULL,
  author_id INT NOT NULL,
  PRIMARY KEY (book_id, author_id),
  FOREIGN KEY (book_id) REFERENCES books(book_id)
    ON DELETE CASCADE ON UPDATE CASCADE,
  FOREIGN KEY (author_id) REFERENCES authors(author_id)
    ON DELETE CASCADE ON UPDATE CASCADE
);

-- Link Books to Authors
INSERT INTO book_authors (book_id, author_id) VALUES
(1, 1),
(2, 2),
(3, 3),
(4, 4),
(5, 5),
(6, 6),
(7, 7),
(8, 8),
(9, 9),
(10, 10);

-- ---------------------------------------------------------
-- 5. Loans (Member borrows a book copy)
-- ---------------------------------------------------------
CREATE TABLE loans (
  loan_id INT AUTO_INCREMENT PRIMARY KEY,
  member_id INT NOT NULL,
  book_id INT NOT NULL,
  loan_date DATE NOT NULL DEFAULT (CURRENT_DATE),
  due_date DATE NOT NULL,
  return_date DATE,
  FOREIGN KEY (member_id) REFERENCES members(member_id)
    ON DELETE CASCADE ON UPDATE CASCADE,
  FOREIGN KEY (book_id) REFERENCES books(book_id)
    ON DELETE CASCADE ON UPDATE CASCADE
);

-- Insert Loans
INSERT INTO loans (member_id, book_id, loan_date, due_date, return_date) VALUES
(1, 1, CURDATE(), DATE_ADD(CURDATE(), INTERVAL 14 DAY), NULL),
(2, 2, CURDATE(), DATE_ADD(CURDATE(), INTERVAL 14 DAY), NULL),
(3, 3, CURDATE(), DATE_ADD(CURDATE(), INTERVAL 14 DAY), NULL),
(4, 4, CURDATE(), DATE_ADD(CURDATE(), INTERVAL 14 DAY), NULL),
(5, 5, CURDATE(), DATE_ADD(CURDATE(), INTERVAL 14 DAY), NULL),
(6, 6, CURDATE(), DATE_ADD(CURDATE(), INTERVAL 14 DAY), NULL),
(7, 7, CURDATE(), DATE_ADD(CURDATE(), INTERVAL 14 DAY), NULL),
(8, 8, CURDATE(), DATE_ADD(CURDATE(), INTERVAL 14 DAY), NULL),
(9, 9, CURDATE(), DATE_ADD(CURDATE(), INTERVAL 14 DAY), NULL),
(10, 10, CURDATE(), DATE_ADD(CURDATE(), INTERVAL 14 DAY), NULL);

-- ---------------------------------------------------------
-- 6. Staff (Librarians)
-- ---------------------------------------------------------
CREATE TABLE staff (
  staff_id INT AUTO_INCREMENT PRIMARY KEY,
  first_name VARCHAR(100) NOT NULL,
  last_name VARCHAR(100) NOT NULL,
  role ENUM('Librarian','Assistant','Admin') NOT NULL DEFAULT 'Librarian',
  email VARCHAR(150) UNIQUE
);

-- Insert Staff
INSERT INTO staff (first_name, last_name, role, email) VALUES
('Jane', 'Doe', 'Librarian', 'janedoe@gmail.com'),
('Peter', 'Kariuki', 'Assistant Librarian', 'peterkariuki@gmail.com'),
('Samuel', 'Mwangi', 'Manager', 'samuelmwangi@gmail.com'),
('Lucy', 'Nduta', 'Clerk', 'lucynduta@gmail.com'),
('John', 'Karanja', 'Technician', 'johnkaranja@gmail.com'),
('Pauline', 'Atieno', 'Archivist', 'paulineatieno@gmail.com'),
('George', 'Kamau', 'Security', 'georgekamau@gmail.com'),
('Mary', 'Nduku', 'Accountant', 'marynduku@gmail.com'),
('Kelvin', 'Mutiso', 'Cleaner', 'kelvinmutiso@gmail.com'),
('Anne', 'Wairimu', 'Assistant', 'annewairimu@gmail.com');


-- ---------------------------------------------------------
-- 7. Reservations (Members can reserve books)
-- ---------------------------------------------------------
CREATE TABLE reservations (
  reservation_id INT AUTO_INCREMENT PRIMARY KEY,
  member_id INT NOT NULL,
  book_id INT NOT NULL,
  reservation_date DATE NOT NULL DEFAULT (CURRENT_DATE),
  status ENUM('active','fulfilled','cancelled') NOT NULL DEFAULT 'active',
  FOREIGN KEY (member_id) REFERENCES members(member_id)
    ON DELETE CASCADE ON UPDATE CASCADE,
  FOREIGN KEY (book_id) REFERENCES books(book_id)
    ON DELETE CASCADE ON UPDATE CASCADE
);

-- Insert Reservations
INSERT INTO reservations (member_id, book_id, reservation_date) VALUES
(1, 2, CURDATE()),
(2, 3, CURDATE()),
(3, 4, CURDATE()),
(4, 5, CURDATE()),
(5, 6, CURDATE()),
(6, 7, CURDATE()),
(7, 8, CURDATE()),
(8, 9, CURDATE()),
(9, 10, CURDATE()),
(10, 1, CURDATE());


-- ---------------------------------------------------------
-- Done
-- ---------------------------------------------------------



