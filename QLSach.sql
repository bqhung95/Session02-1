CREATE DATABASE LibraryDB;
CREATE SCHEMA library;
CREATE TABLE library.Books(
    book_id SERIAL PRIMARY KEY,
    title varchar(100) NOT NULL,
    author varchar(50) NOT NULL,
    published_year int,
    price numeric(10,3)
);

/* Thêm cột create_at với dữ liệu timestamp*/
ALTER TABLE library.Books ADD COLUMN create_at timestamp default CURRENT_TIMESTAMP;

/*Xóa bảng book*/
DROP TABLE library.Books;