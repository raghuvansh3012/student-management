# Experiment 8: REST API Testing with cURL & Automated JUnit/MockMvc Tests

## Aim
Configure MySQL `AUTO_INCREMENT` ID generation, test complete CRUD endpoints using cURL, and automate endpoint/validation verification using Spring Boot Test, JUnit 5, and `MockMvc`.

## Changes Made
- **`Student.java`:** Switched `id` to `Integer` with `@GeneratedValue(strategy = GenerationType.IDENTITY)`, removed `@Positive`, and used 2-arg constructor `Student(String name, String email)`.
- **`db-correction.sql`:** One-time MySQL migration script to enable `AUTO_INCREMENT` on `students.id` while preserving the `course.student_id` foreign key.
- **`StudentManagementApplicationTests.java`:** Added `@AutoConfigureMockMvc` tests for `/hello`, validation error handling (`400 Bad Request`), and security checks.

## Run Automated Tests
```bash
mvn test
```
