# Library Management System (Jakarta EE)

A simple library management web application built with **Jakarta EE (Servlets + JSP)**, using **PostgreSQL** as the database. Users can register, log in, and manage a collection of books (create, list, update, delete).

## Features

- User registration and login (session-based authentication)
- Route protection via a servlet `Filter` — unauthenticated users are redirected to the login page
- Book management (CRUD):
  - Add a new book
  - View the list of all books
  - Update book details
  - Delete a book
- Server-rendered pages with JSP + custom CSS

## Tech Stack

- **Java** (Jakarta EE 6.0 — Servlet API)
- **JSP** for server-side rendering
- **PostgreSQL** + JDBC for persistence
- **Lombok** to reduce boilerplate (`@Getter`, `@Setter`, `@Builder`, etc.)
- **Maven** for build and dependency management

## Project Structure

```
src/main/java/jakarta/lesson_4_jakarta/
├── entity/       # Book, User
├── repository/   # BookRepository, UserRepository (JDBC data access)
├── service/      # AuthService
├── filter/       # Auth filter (protects routes)
└── servlets/     # HomeServlet, LoginServlet, RegistarionServlet, LogOutServlet,
                   # BookCreateServlet, BookListServlet, UpdateBookServlet, DeleteBookServlet

src/main/webapp/
├── html/         # JSP pages (login, registration, home, book_list, book_create, book_update)
└── css_file/     # Stylesheets
```

## Routes

| Method | Path                | Description                     |
|--------|---------------------|----------------------------------|
| GET    | `/home`              | Home page                       |
| GET/POST | `/register`        | User registration               |
| GET/POST | `/login`           | User login                      |
| GET/POST | `/logout`          | Log out and invalidate session  |
| GET/POST | `/book/create`     | Add a new book                  |
| GET    | `/book/list`         | List all books                  |
| GET/POST | `/book/update/{id}` | Update a book                   |
| GET    | `/book/delete/{id}`  | Delete a book                   |

## Prerequisites

- JDK 17+
- Apache Maven
- PostgreSQL running locally
- A servlet container (e.g. Apache Tomcat 10+)

## Database Setup

Create a database and the following tables:

```sql
CREATE TABLE users (
    id SERIAL PRIMARY KEY,
    full_name VARCHAR(255) NOT NULL,
    username VARCHAR(255) UNIQUE NOT NULL,
    password VARCHAR(255) NOT NULL
);

CREATE TABLE books (
    id SERIAL PRIMARY KEY,
    title VARCHAR(255) NOT NULL,
    author VARCHAR(255) NOT NULL,
    pages INT
);
```

By default, the app connects to `jdbc:postgresql://localhost:5432/postgres` with user `postgres`. Update the connection details in `BookRepository` and `UserRepository` to match your local setup before running.

## Running the App

```bash
mvn clean package
```

Deploy the generated `.war` file (from `target/`) to your servlet container (e.g. Tomcat's `webapps/` folder), then open:

```
http://localhost:8080/<context-path>/home
```

## Known Limitations / Roadmap

This is a learning project focused on core Jakarta EE concepts (servlets, filters, JSP, JDBC). A few things are intentionally left as next steps:

- [ ] Hash passwords instead of storing them as plain text
- [ ] Use `PreparedStatement` consistently across all queries
- [ ] Add input validation (empty fields, invalid numbers)
- [ ] Move DB connection details out of source code into a config file
- [ ] Use a connection pool instead of opening a new connection per query

## License

This project was built for learning purposes.
