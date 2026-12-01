# Student Management System — Enterprise Java Lab (Experiments 1–9)

A complete RESTful **Student & Course Management** backend application built with **Spring Boot**, **Spring Data JPA**, **MySQL**, **Bean Validation**, **Spring Security**, and **JUnit 5 / MockMvc**. This repository consolidates all Enterprise Java Lab experiments (Experiments 1–9) into a single, production-structured Maven project.

---

## Tech Stack

- **Language:** Java 21
- **Framework:** Spring Boot 3.4.5
- **Build Tool:** Apache Maven
- **Web Layer:** Spring Web (`spring-boot-starter-web`)
- **Persistence:** Spring Data JPA / Hibernate (`spring-boot-starter-data-jpa`)
- **Database:** MySQL 8.x (`mysql-connector-j`)
- **Validation:** Jakarta Bean Validation (`spring-boot-starter-validation`)
- **Security:** Spring Security (`spring-boot-starter-security` — HTTP Basic Authentication)
- **Developer Tools:** Spring Boot DevTools (`spring-boot-devtools`)
- **Testing:** JUnit 5 & Spring MockMvc (`spring-boot-starter-test`)

---

## Project Structure

```text
student-management/
├── pom.xml
├── README.md
├── .gitignore
├── Experiment-01-Setup/                              # Exp 1: Project setup & properties
├── Experiment-02-Basic-REST-API/                     # Exp 2: HelloController & Student POJO
├── Experiment-03-In-Memory-CRUD/                     # Exp 3: ArrayList CRUD endpoints
├── Experiment-04-MySQL-JPA/                          # Exp 4: MySQL & Spring Data JPA
├── Experiment-05-JPA-Queries-Pagination-Sorting/     # Exp 5: Derived queries, Pageable, Sort
├── Experiment-06-One-to-Many-Student-Course/         # Exp 6: Student <-> Course relationship
├── Experiment-07-Validation-Exception-Handling/      # Exp 7: @Valid & GlobalExceptionHandler
├── Experiment-08-cURL-and-MockMvc-Testing/           # Exp 8: SQL migration & MockMvc tests
├── Experiment-09-Spring-Security-Basic-Auth/         # Exp 9: SecurityConfig & HTTP Basic Auth
└── src/                                              # Complete integrated Spring Boot project
    ├── main/
    │   ├── java/com/example/ucs067/studentmanagement/
    │   │   ├── StudentManagementApplication.java   # Application entry point (@SpringBootApplication)
    │   │   ├── Student.java                        # JPA Entity (@Entity, validation, @OneToMany)
    │   │   ├── Course.java                         # JPA Entity (@Entity, @ManyToOne)
    │   │   ├── config/
    │   │   │   └── SecurityConfig.java             # HTTP Basic Auth & endpoint authorization rules
    │   │   ├── controller/
    │   │   │   └── HelloController.java            # REST API endpoints (CRUD, search, paging, courses)
    │   │   ├── exception/
    │   │   │   └── GlobalExceptionHandler.java     # Centralized @RestControllerAdvice error handler
    │   │   └── repository/
    │   │       ├── StudentRepository.java          # JpaRepository + derived query methods
    │   │       └── CourseRepository.java           # JpaRepository for Course
    │   └── resources/
    │       └── application.properties              # Server port, MySQL datasource, JPA & security config
    └── test/
        ├── java/com/example/ucs067/studentmanagement/
        │   └── StudentManagementApplicationTests.java  # Automated MockMvc integration tests
        └── resources/
            └── application.properties                  # Isolated H2 (MySQL mode) config for tests
```

---

## Lab Experiments Implemented (1–9)

| Experiment | Folder | What Was Implemented |
|---|---|---|
| **Exp 1** | [Experiment-01-Setup](./Experiment-01-Setup) | Initialized Maven project with Spring Web & DevTools, configured `server.port=8081` and Git repository. |
| **Exp 2** | [Experiment-02-Basic-REST-API](./Experiment-02-Basic-REST-API) | Created `Student` POJO and `HelloController` exposing `/hello`, `/student`, and `/students`. |
| **Exp 3** | [Experiment-03-In-Memory-CRUD](./Experiment-03-In-Memory-CRUD) | Added `GET`, `POST`, `PUT`, and `DELETE` endpoints with `@PathVariable`, `@RequestBody`, and `ResponseEntity` status handling. |
| **Exp 4** | [Experiment-04-MySQL-JPA](./Experiment-04-MySQL-JPA) | Connected MySQL (`studentdb`), converted `Student` to a `@Entity` mapped to `students`, created `StudentRepository`, and persisted CRUD operations to MySQL. |
| **Exp 5** | [Experiment-05-JPA-Queries-Pagination-Sorting](./Experiment-05-JPA-Queries-Pagination-Sorting) | Added `findByName`, `findByNameContaining`, and `findByEmail` derived queries plus `Pageable` (`/students/page`) and `Sort` (`/students/sort/name`) endpoints. |
| **Exp 6** | [Experiment-06-One-to-Many-Student-Course](./Experiment-06-One-to-Many-Student-Course) | Created `Course` entity with `@ManyToOne`, linked `Student` with `@OneToMany(mappedBy = "student", cascade = CascadeType.ALL, orphanRemoval = true)`, added `@JsonManagedReference` / `@JsonBackReference`, and exposed `/courses` and `POST /students/{studentId}/courses`. |
| **Exp 7** | [Experiment-07-Validation-Exception-Handling](./Experiment-07-Validation-Exception-Handling) | Added `@NotBlank` and `@Email` constraints, enabled `@Valid` in controller `POST`/`PUT` methods, and created `GlobalExceptionHandler` (`@RestControllerAdvice`) to return clean HTTP `400 Bad Request` JSON responses. |
| **Exp 8** | [Experiment-08-cURL-and-MockMvc-Testing](./Experiment-08-cURL-and-MockMvc-Testing) | Configured `AUTO_INCREMENT` ID generation (`@GeneratedValue(strategy = GenerationType.IDENTITY)` with `Integer id`), tested full CRUD lifecycle via cURL, and wrote MockMvc tests in `StudentManagementApplicationTests`. |
| **Exp 9** | [Experiment-09-Spring-Security-Basic-Auth](./Experiment-09-Spring-Security-Basic-Auth) | Added `spring-boot-starter-security`, configured `SecurityConfig` with HTTP Basic Authentication, permitted public `GET /hello`, protected all other endpoints, and verified `200`/`401` responses. |

*(Note: Experiments 10 and 11 covering Docker/deployment are excluded as instructed.)*

---

## Prerequisites

- **Java JDK 21+**
- **Apache Maven 3.9+** (or IntelliJ IDEA with bundled Maven)
- **MySQL Server 8.x** running on `localhost:3306`

---

## How to Run the Application

### 1. Create the MySQL Database

Log in to MySQL and create the database:

```sql
CREATE DATABASE IF NOT EXISTS studentdb;
```

If upgrading from an older schema where `students.id` was not `AUTO_INCREMENT`:

```sql
USE studentdb;
ALTER TABLE students MODIFY COLUMN id INT NOT NULL AUTO_INCREMENT;
```

### 2. Configure `application.properties`

Open `src/main/resources/application.properties` and set your local MySQL credentials if required:

```properties
spring.application.name=student-management
server.port=8081

spring.datasource.url=jdbc:mysql://localhost:3306/studentdb
spring.datasource.username=root
spring.datasource.password=YOUR_MYSQL_PASSWORD
spring.jpa.hibernate.ddl-auto=update
spring.jpa.show-sql=true

spring.security.user.name=admin
spring.security.user.password=admin123
```

### 3. Build & Start the Server

Using Maven:

```bash
mvn spring-boot:run
```

Or run `StudentManagementApplication.java` directly from **IntelliJ IDEA**.

The server starts on **`http://localhost:8081`**.

---

## API Endpoints & cURL Usage

- **Default Credentials (HTTP Basic Auth):** `admin` / `admin123`
- **Public Endpoint:** `GET /hello` requires no authentication.
- **Protected Endpoints:** All other routes require authentication.

| Method | Endpoint | Auth Required | Description |
|---|---|---|---|
| `GET` | `/hello` | No | Health/greeting check (`Hello, Spring Boot!`) |
| `GET` | `/student` | Yes | Sample student object |
| `GET` | `/students` | Yes | List all students with enrolled courses |
| `GET` | `/students/{id}` | Yes | Get student by ID (`404` if not found) |
| `POST` | `/students` | Yes | Create a new student (`@Valid` enforced) |
| `PUT` | `/students/{id}` | Yes | Update an existing student (`@Valid` enforced) |
| `DELETE` | `/students/{id}` | Yes | Delete a student by ID |
| `GET` | `/students/search/name/{name}` | Yes | Exact name search |
| `GET` | `/students/search/name/contains/{keyword}` | Yes | Substring name search |
| `GET` | `/students/search/email/{email}` | Yes | Search by email |
| `GET` | `/students/page?page=0&size=2` | Yes | Paginated student listing |
| `GET` | `/students/sort/name` | Yes | Students sorted alphabetically by name |
| `GET` | `/courses` | Yes | List all courses |
| `POST` | `/students/{studentId}/courses` | Yes | Assign a new course to a student |

### Sample cURL Commands

```bash
# Public endpoint (200 OK)
curl -i http://localhost:8081/hello

# Unauthenticated request to protected endpoint (401 Unauthorized)
curl -i http://localhost:8081/students

# List all students with credentials (200 OK)
curl -i -u admin:admin123 http://localhost:8081/students

# Create a valid student
curl -i -u admin:admin123 -X POST http://localhost:8081/students ^
  -H "Content-Type: application/json" ^
  -d "{\"name\":\"Karan Verma\",\"email\":\"karan@example.com\"}"

# Test validation error handling (400 Bad Request)
curl -i -u admin:admin123 -X POST http://localhost:8081/students ^
  -H "Content-Type: application/json" ^
  -d "{\"name\":\"\",\"email\":\"not-an-email\"}"

# Assign a course to Student ID 1
curl -i -u admin:admin123 -X POST http://localhost:8081/students/1/courses ^
  -H "Content-Type: application/json" ^
  -d "{\"courseName\":\"Enterprise Java\",\"credits\":4}"

# Update a student
curl -i -u admin:admin123 -X PUT http://localhost:8081/students/1 ^
  -H "Content-Type: application/json" ^
  -d "{\"name\":\"Rahul Sharma\",\"email\":\"rahul.sharma@example.com\"}"

# Delete a student
curl -i -u admin:admin123 -X DELETE http://localhost:8081/students/1
```

---

## Automated Testing

Run the JUnit 5 + MockMvc test suite (`StudentManagementApplicationTests.java`) with:

```bash
mvn test
```

*(Tests use an isolated in-memory H2 database configured in MySQL compatibility mode via `src/test/resources/application.properties`, so `mvn test` runs out of the box without modifying your local MySQL database.)*

The test suite verifies:
- Spring application context loading (`contextLoads`)
- Public `/hello` endpoint response (`200 OK`)
- Spring Security blocking unauthenticated `/students` access (`401 Unauthorized`)
- Spring Security rejecting invalid credentials (`401 Unauthorized`)
- Bean Validation + `GlobalExceptionHandler` returning `400 Bad Request` with field-level messages

---

## Key Concepts & Learning Outcomes

1. **RESTful Architecture:** Designing clean resource-oriented endpoints using `@RestController`, `@GetMapping`, `@PostMapping`, `@PutMapping`, `@DeleteMapping`, `@PathVariable`, `@RequestBody`, and `ResponseEntity`.
2. **Inversion of Control (IoC) & Dependency Injection (DI):** Decoupling controllers, repositories, and security components via constructor injection managed by the Spring IoC container.
3. **ORM & Spring Data JPA:** Mapping Java entities (`@Entity`, `@Table`, `@Id`, `@GeneratedValue`) to MySQL tables via Hibernate without boilerplate SQL.
4. **Derived Queries, Pagination & Sorting:** Building dynamic queries from repository method names (`findByName`, `findByNameContaining`, `findByEmail`) and supporting `Pageable` and `Sort`.
5. **Entity Relationships:** Modeling bidirectional `@OneToMany` / `@ManyToOne` associations with cascading persistence (`CascadeType.ALL`), orphan removal, and `@JsonManagedReference` / `@JsonBackReference` to prevent infinite JSON recursion.
6. **Input Validation & Global Exception Handling:** Enforcing data integrity with Jakarta Bean Validation (`@NotBlank`, `@Email`, `@Valid`) and centralizing error formatting using `@RestControllerAdvice` and `@ExceptionHandler`.
7. **API Security:** Protecting endpoints using `SecurityFilterChain` in Spring Security with HTTP Basic Authentication and selective public route configuration.
8. **Automated Testing:** Writing repeatable integration tests using `@SpringBootTest`, `@AutoConfigureMockMvc`, and `MockMvc`.
