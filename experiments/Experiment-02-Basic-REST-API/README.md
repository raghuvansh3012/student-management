# Experiment 2: Basic Spring Boot REST API

## Aim
Build a basic REST controller (`HelloController`) and model class (`Student`) to expose GET endpoints over embedded Tomcat on port `8081`.

## Endpoints Implemented
- `GET /hello` — Returns `"Hello, Spring Boot!"`
- `GET /student` — Returns a single `Student` JSON object
- `GET /students` — Returns a list of `Student` JSON objects

## Key Concepts
- `@SpringBootApplication` — Enables auto-configuration and component scanning.
- `@RestController` — Combines `@Controller` and `@ResponseBody` to return JSON/text directly.
- `@GetMapping` — Maps HTTP GET requests to handler methods.

## Test URLs
- `http://localhost:8081/hello`
- `http://localhost:8081/student`
- `http://localhost:8081/students`
