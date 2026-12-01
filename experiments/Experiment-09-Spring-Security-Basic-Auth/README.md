# Experiment 9: API Authentication with Spring Security (HTTP Basic Auth)

## Aim
Secure all REST API endpoints using **Spring Security** with HTTP Basic Authentication while keeping `GET /hello` publicly accessible.

## Changes Made
- **`pom.xml`:** Added `spring-boot-starter-security`.
- **`application.properties`:** Configured demonstration credentials (`admin` / `admin123`).
- **`SecurityConfig.java`:** Configured `SecurityFilterChain`:
  - Disabled CSRF for stateless HTTP Basic API testing.
  - Permitted `GET /hello` without authentication.
  - Required authentication for all other endpoints.
  - Enabled `.httpBasic(withDefaults())`.

## Verification Commands
```bash
# Public endpoint (200 OK)
curl -i http://localhost:8081/hello

# Protected endpoint without credentials (401 Unauthorized)
curl -i http://localhost:8081/students

# Protected endpoint with valid credentials (200 OK)
curl -i -u admin:admin123 http://localhost:8081/students

# Protected endpoint with invalid credentials (401 Unauthorized)
curl -i -u admin:wrong123 http://localhost:8081/students
```
