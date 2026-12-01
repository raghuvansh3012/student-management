# Experiment 3: In-Memory CRUD Operations

## Aim
Implement full **Create, Read, Update, Delete (CRUD)** REST APIs using an in-memory `ArrayList<Student>`.

## Changes Made
- **`Student.java`**: Added default no-arg constructor and setter methods (`setId`, `setName`, `setEmail`) so Jackson can deserialize incoming JSON payloads.
- **`HelloController.java`**: Replaced fixed list with a mutable `ArrayList` and added:
  - `GET /students` — Get all students
  - `POST /students` — Add a new student (`@PostMapping`, `@RequestBody`)
  - `GET /students/{id}` — Get student by ID (`@PathVariable`, `ResponseEntity` with `200` / `404`)
  - `PUT /students/{id}` — Update student details (`@PutMapping`)
  - `DELETE /students/{id}` — Delete student by ID (`@DeleteMapping`)

## Sample cURL Commands
```bash
# Create
curl -X POST http://localhost:8081/students -H "Content-Type: application/json" -d "{\"id\":4,\"name\":\"Neha\",\"email\":\"neha@example.com\"}"

# Update
curl -X PUT http://localhost:8081/students/2 -H "Content-Type: application/json" -d "{\"id\":2,\"name\":\"Priya Sharma\",\"email\":\"priya.sharma@example.com\"}"

# Delete
curl -X DELETE http://localhost:8081/students/3

# Verify 404 after deletion
curl -i http://localhost:8081/students/3
```
