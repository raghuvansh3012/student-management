# Experiment 4: MySQL Database & Spring Data JPA Integration

## Aim
Replace in-memory `ArrayList` storage with persistent **MySQL** storage using **Spring Data JPA** and **Hibernate**.

## Changes Made
1. **Database Setup:** Created `studentdb` in MySQL (`CREATE DATABASE studentdb;`).
2. **Dependencies:** Added `spring-boot-starter-data-jpa` and `mysql-connector-j`.
3. **`application.properties`:** Configured JDBC URL, username, password, `spring.jpa.hibernate.ddl-auto=update`, and `spring.jpa.show-sql=true`.
4. **`Student.java`:** Annotated with `@Entity`, `@Table(name = "students")`, and `@Id`.
5. **`StudentRepository.java`:** Created interface extending `JpaRepository<Student, Integer>`.
6. **`HelloController.java`:** Injected `StudentRepository` via constructor injection and used `findAll()`, `save()`, `findById()`, `existsById()`, and `deleteById()`.
