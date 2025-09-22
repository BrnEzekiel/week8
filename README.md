# 📚 Library Management Database

This project is a **relational database schema** for managing a library system.  
It covers essential operations such as managing members, books, authors, staff, loans, and reservations.

---

## 🛠️ Features

- **Members**: Register and track library users.
- **Authors**: Store author details and prevent duplicates.
- **Books**: Manage book inventory with ISBNs and copies available.
- **Book-Authors**: Handle many-to-many relationships between books and authors.
- **Loans**: Track borrowed books with due dates and return status.
- **Staff**: Maintain details about library staff and their roles.
- **Reservations**: Allow members to reserve books in advance.

---

## 📂 Database Schema Overview

- `members` – Library users  
- `authors` – Authors of books  
- `books` – Book details and copies available  
- `book_authors` – Many-to-many mapping of books and authors  
- `loans` – Records of books borrowed by members  
- `staff` – Librarians and other staff members  
- `reservations` – Reservations placed by members  

---

## ⚡ Quick Setup

1. Clone the repo:
   ```bash
   git clone <your-repo-url>
   cd <your-repo-name>
   ```

2. Import the SQL script into MySQL:
   ```bash
   mysql -u root -p < library_db.sql
   ```

3. Select the database:
   ```sql
   USE library_db;
   ```

---

## 📊 Sample Queries

- **List all available books**
  ```sql
  SELECT title, copies_available FROM books;
  ```

- **Find overdue loans**
  ```sql
  SELECT l.loan_id, m.first_name, m.last_name, b.title, l.due_date
  FROM loans l
  JOIN members m ON l.member_id = m.member_id
  JOIN books b ON l.book_id = b.book_id
  WHERE l.return_date IS NULL AND l.due_date < CURDATE();
  ```

- **Show reservations by member**
  ```sql
  SELECT m.first_name, m.last_name, b.title, r.status
  FROM reservations r
  JOIN members m ON r.member_id = m.member_id
  JOIN books b ON r.book_id = b.book_id;
  ```

---

## 🚀 Future Enhancements

- Add `genres` table for book categorization.  
- Track **fines** for overdue books.  
- Improve staff roles with better ENUM or reference table.  
- Introduce audit logs for loan transactions.  

---

## 👨‍💻 Author

- Brian   
