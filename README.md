# Student Management System

A web-based Student Management System built using **Java, JSP, Servlets, JDBC, and MySQL**. This application allows administrators to manage student records through a simple dashboard.

## Features

- View all student records
- Add new student records
- Update student information
- Delete student records
- Search students (planned)
- MySQL database integration
- Dynamic dashboard using JSP and Servlets

## Tech Stack

| Technology | Purpose |
|---|---|
| Java | Backend programming |
| JSP | Dynamic web pages |
| Servlets | Request handling |
| JDBC | Database connectivity |
| MySQL | Database |
| HTML & CSS | Frontend |
| Apache Tomcat 10.1 | Server |
| Eclipse IDE | Development environment |

## Project Structure

```text
Student-Management-System/
├── src/
│   ├── main/
│   │   ├── java/
│   │   │   └── com/sms/
│   │   │       ├── controller/
│   │   │       ├── dao/
│   │   │       ├── model/
│   │   │       └── util/
│   │   └── webapp/
│   │       ├── css/
│   │       ├── index.jsp
│   │       └── META-INF/
├── db.properties.example
├── .gitignore
└── README.md
```

## Database Setup

1. Open MySQL Workbench.
2. Create a database:

```sql
CREATE DATABASE student_management;
USE student_management;
```

3. Create the students table:

```sql
CREATE TABLE students (
    id INT PRIMARY KEY AUTO_INCREMENT,
    name VARCHAR(100) NOT NULL,
    email VARCHAR(100) NOT NULL UNIQUE,
    phone VARCHAR(15),
    department VARCHAR(100),
    course VARCHAR(100),
    semester INT,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
```

## Configuration

1. Copy `db.properties.example`.
2. Create your own `db.properties` file in the Java source folder.
3. Add your MySQL