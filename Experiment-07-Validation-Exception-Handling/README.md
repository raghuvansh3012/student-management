# Experiment 7: Input Validation & Centralized Exception Handling

## Aim
Validate incoming request payloads (`@Valid`, `@NotBlank`, `@Email`) and return structured HTTP `400 Bad Request` error responses via `@RestControllerAdvice`.

## Changes Made
- **`pom.xml`:** Added `spring-boot-starter-validation`.
- **`Student.java`:** Added `@NotBlank` and `@Email` constraints with custom messages.
- **`HelloController.java`:** Enabled `@Valid` on `POST /students` and `PUT /students/{id}`.
- **`GlobalExceptionHandler.java`:** Created `@RestControllerAdvice` handling `MethodArgumentNotValidException` and returning field-to-message JSON errors with `400 Bad Request`.

## Sample cURL Commands
```bash
# Invalid student (returns 400 Bad Request)
curl -i -X POST http://localhost:8081/students -H "Content-Type: application/json" -d "{\"id\":10,\"name\":\"\",\"email\":\"not-an-email\"}"

# Valid student (returns 200 OK)
curl -i -X POST http://localhost:8081/students -H "Content-Type: application/json" -d "{\"id\":10,\"name\":\"Neha Sharma\",\"email\":\"neha@example.com\"}"
```
