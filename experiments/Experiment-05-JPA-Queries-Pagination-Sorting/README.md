# Experiment 5: Derived Query Methods, Pagination & Sorting

## Aim
Extend `StudentRepository` with derived query methods (without writing manual SQL) and add pagination and sorting endpoints.

## Derived Query Methods Added
- `findByName(String name)` → `SELECT * FROM students WHERE name = ?`
- `findByNameContaining(String keyword)` → `SELECT * FROM students WHERE name LIKE %?%`
- `findByEmail(String email)` → `SELECT * FROM students WHERE email = ?`

## Endpoints Added
- `GET /students/search/name/{name}`
- `GET /students/search/name/contains/{keyword}`
- `GET /students/search/email/{email}`
- `GET /students/page?page=0&size=2` (`Pageable`)
- `GET /students/sort/name` (`Sort.by("name")`)
