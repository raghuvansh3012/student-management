-- One-time MySQL schema migration to enable AUTO_INCREMENT on students.id
USE studentdb;

SHOW TABLES;
DESCRIBE students;

-- Check exact foreign key name first using: SHOW CREATE TABLE course;
ALTER TABLE course DROP FOREIGN KEY FKk8cjbc26apsiim9kt00ryasi1;

ALTER TABLE students
MODIFY COLUMN id INT NOT NULL AUTO_INCREMENT;

ALTER TABLE course
ADD CONSTRAINT FKk8cjbc26apsiim9kt00ryasi1
FOREIGN KEY (student_id) REFERENCES students(id);

DESCRIBE students;
DESCRIBE course;
