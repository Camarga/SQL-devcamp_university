USE devcamp_university;

INSERT INTO professors(professors_name, professors_course) VALUES
('Jose Gonzalez', 'Matematicas');

INSERT INTO professors(professors_name, professors_course) VALUES
('Maria Martinez', 'Ciencias');

INSERT INTO professors(professors_name, professors_course) VALUES
('Toni Saez', 'Historia');

INSERT INTO professors(professors_name, professors_course) VALUES
('Peter Smith', 'English');

INSERT INTO professors(professors_name, professors_course) VALUES
('Sonia Ruiz', 'Informatica');

INSERT INTO students(student_name, enrollment_date) VALUES
('Juan Martinez', '2020-09-01');

INSERT INTO students(student_name, enrollment_date) VALUES
('Marta Calvo', '2021-09-01');

INSERT INTO students(student_name, enrollment_date) VALUES
('Luisa Ruiz', '2021-09-10');

INSERT INTO students(student_name, enrollment_date) VALUES
('Ana Lopez', '2022-10-01');

INSERT INTO students(student_name, enrollment_date) VALUES
('Pedro Torres', '2020-09-02');

INSERT INTO courses(course_name, professor_id) VALUES
('Algebra', 1);

INSERT INTO courses(course_name, professor_id) VALUES
('Programacion', 5);

INSERT INTO courses(course_name, professor_id) VALUES
('Historia de Europa', 3);

INSERT INTO courses(course_name, professor_id) VALUES
('Anatomia', 2);

INSERT INTO courses(course_name, professor_id) VALUES
('Commerce English', 4);

INSERT INTO grades(student_id, course_id, grade) VALUES
(1, 1, 6.5);

INSERT INTO grades(student_id, course_id, grade) VALUES
(1, 3, 8.8);

INSERT INTO grades(student_id, course_id, grade) VALUES
(2, 3, 9);

INSERT INTO grades(student_id, course_id, grade) VALUES
(2, 5, 8.8);

INSERT INTO grades(student_id, course_id, grade) VALUES
(4, 4, 9.8);

INSERT INTO grades(student_id, course_id, grade) VALUES
(5, 5, 8.6);

INSERT INTO grades(student_id, course_id, grade) VALUES
(3, 3, 7.7);

-- nota media cada profesor 
SELECT p.professors_name, AVG(g.grade) AS average_grade
FROM professors p
JOIN courses c ON p.professors_id = c.professor_id
JOIN grades g ON c.course_id = g.course_id
GROUP BY p.professors_id;

-- mejores calificaciones por estudiante
SELECT s.student_name, MAX(g.grade) AS top_grade
FROM students s
JOIN grades g ON s.student_id = g.student_id
GROUP BY s.student_id;

-- ordenar estudiantes segun curso
SELECT s.student_name, c.course_name
FROM students s
JOIN grades g ON s.student_id = g.student_id
JOIN courses c ON g.course_id = c.course_id
ORDER BY s.student_name, c.course_name;

-- informe resumido
SELECT c.course_name, AVG(g.grade) AS average_grade
FROM courses c
JOIN grades g ON c.course_id = g.course_id
GROUP BY c.course_name
ORDER BY average_grade ASC;

-- estudiante y profesor con mas cursos en comun
SELECT s.student_name AS student,
       p.professors_name AS professor,
       COUNT(*) AS common_courses
FROM grades g
JOIN students s ON g.student_id = s.student_id
JOIN courses c ON g.course_id = c.course_id
JOIN professors p ON c.professor_id = p.professors_id
GROUP BY s.student_id, p.professors_id
ORDER BY common_courses DESC
LIMIT 1;
