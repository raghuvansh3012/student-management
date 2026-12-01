# Experiment 1: Environment Setup & Spring Boot Project Initialization

## Aim
Set up the development environment (JDK 21, IntelliJ IDEA, Apache Maven, MySQL Server) and initialize the Spring Boot `student-management` project.

## Project Configuration
- **Name:** `student-management`
- **Build Tool:** Maven
- **Language:** Java 21
- **Group:** `com.example.ucs067`
- **Artifact:** `student-management`
- **Package Name:** `com.example.ucs067.studentmanagement`
- **Packaging:** Jar
- **Initial Dependencies:**
  - `spring-boot-starter-web` (Spring Web)
  - `spring-boot-devtools` (Spring Boot DevTools)
  - `spring-boot-starter-test`

## Verification Checklist
1. Verify Java installation (`java -version`)
2. Verify MySQL installation (`mysql --version`)
3. Initialize Git repository in project root
4. Configure `application.properties` with application name and port `8081`

## Files in This Stage
- `application.properties` — sets `spring.application.name=student-management` and `server.port=8081`
- `StudentManagementApplication.java` — Spring Boot main entry point
