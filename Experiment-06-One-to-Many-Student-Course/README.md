# Experiment 6: One-to-Many Relationship (Student–Course)

## Aim
Model a bidirectional **One-to-Many** relationship between `Student` and `Course` using JPA, and prevent infinite JSON serialization loops.

## Implementation Summary
- **`Course.java`:** Created `@Entity` with `@Id @GeneratedValue(strategy = GenerationType.IDENTITY)`, `courseName`, `credits`, and `@ManyToOne @JsonBackReference private Student student`.
- **`Student.java`:** Added `@OneToMany(mappedBy = "student", cascade = CascadeType.ALL, orphanRemoval = true)` with `@JsonManagedReference`.
- **`CourseRepository.java`:** Added `JpaRepository<Course, Integer>`.
- **`HelloController.java`:** Added `GET /courses` and `POST /students/{studentId}/courses`.

## Key Concepts
- `@OneToMany` + `@ManyToOne` (owning side holds `student_id` foreign key in `course` table).
- `CascadeType.ALL` + `orphanRemoval = true` propagate lifecycle operations from `Student` to `Course`.
- `@JsonManagedReference` / `@JsonBackReference` prevent infinite JSON recursion.

## Sample cURL Commands
```bash
curl -X POST http://localhost:8081/students/1/courses -H "Content-Type: application/json" -d "{\"courseName\":\"Enterprise Java\",\"credits\":4}"
curl -X POST http://localhost:8081/students/1/courses -H "Content-Type: application/json" -d "{\"courseName\":\"Database Management Systems\",\"credits\":3}"
```
