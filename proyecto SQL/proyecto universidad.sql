CREATE DATABASE Universidad;
USE Universidad;

CREATE TABLE Estudiantes (
    id_estudiante INT AUTO_INCREMENT PRIMARY KEY,
    nombre VARCHAR(100) NOT NULL,
    apellido VARCHAR(100) NOT NULL,
    fecha_nacimiento DATE
);

CREATE TABLE Profesores (
    id_profesor INT AUTO_INCREMENT PRIMARY KEY,
    nombre VARCHAR(100) NOT NULL,
    apellido VARCHAR(100) NOT NULL,
    asignatura VARCHAR(100)
);

CREATE TABLE Cursos (
    id_curso INT AUTO_INCREMENT PRIMARY KEY,
    nombre_curso VARCHAR(100) NOT NULL,
    id_profesor INT,
    FOREIGN KEY (id_profesor) REFERENCES Profesores(id_profesor)
);

CREATE TABLE Calificaciones (
    id_calificacion INT AUTO_INCREMENT PRIMARY KEY,
    id_estudiante INT,
    id_curso INT,
    calificacion DECIMAL(4,2),
    FOREIGN KEY (id_estudiante) REFERENCES Estudiantes(id_estudiante),
    FOREIGN KEY (id_curso) REFERENCES Cursos(id_curso)
);

INSERT INTO Estudiantes (nombre, apellido, fecha_nacimiento) VALUES
('Aida', 'Perez', '2000-05-10'),
('Jorge', 'Lopez', '1999-08-20'),
('Garazi', 'Biain', '1990-04-22'),
('Oier', 'Gomez', '2001-11-30');

INSERT INTO Profesores (nombre, apellido, asignatura) VALUES
('Txema', 'Canales', 'Matematicas'),
('Mikel', 'Fernández', 'Historia'),
('Unai', 'Cerro', 'Economia'),
('June', 'Canedo', 'Informatica');

INSERT INTO Cursos (nombre_curso, id_profesor) VALUES
('Algebra', 1),
('Programacion', 2),
('Economia', 3),
('Estadistica', 1);

INSERT INTO Calificaciones (id_estudiante, id_curso, calificacion) VALUES
(1, 1, 8.5), (1, 2, 7.8), (1, 3, 9.0),
(2, 1, 9.2), (2, 2, 8.8), (2, 4, 7.4),
(3, 1, 7.1), (3, 2, 8.4), (3, 3, 9.5),
(4, 1, 6.5), (4, 2, 7.9), (4, 3, 6.8);

-- Nota media que otorga cada profesor
SELECT 
    p.nombre, 
    p.apellido, 
    p.asignatura,
    COALESCE(AVG(ca.calificacion), 0) AS promedio_otorgado
FROM Profesores p
LEFT JOIN Cursos cu 
ON p.id_profesor = cu.id_profesor
LEFT JOIN Calificaciones ca 
ON cu.id_curso = ca.id_curso
GROUP BY p.id_profesor;

-- Las mejores calificaciones de cada estudiante
SELECT 
    e.nombre, 
    e.apellido,
    MAX(ca.calificacion) AS mejor_calificacion
FROM Estudiantes e
LEFT JOIN Calificaciones ca 
ON e.id_estudiante = ca.id_estudiante
GROUP BY e.id_estudiante;

-- Ordenar estudiantes por los cursos en los que están inscritos
SELECT 
    e.nombre, 
    e.apellido, 
    cu.nombre_curso
FROM Estudiantes e
LEFT JOIN Calificaciones ca 
ON e.id_estudiante = ca.id_estudiante
LEFT JOIN Cursos cu 
ON ca.id_curso = cu.id_curso
ORDER BY e.nombre, cu.nombre_curso;

-- Informe de cursos  y calificaciones promedio
SELECT 
    cu.nombre_curso,
    AVG(ca.calificacion) AS promedio_curso
FROM Cursos cu
LEFT JOIN Calificaciones ca 
ON cu.id_curso = ca.id_curso
GROUP BY cu.id_curso, cu.nombre_curso
ORDER BY promedio_curso ASC;

-- Estudiante y profesor con más cursos en común
SELECT 
    e.nombre AS estudiante, 
    e.apellido,
    p.nombre AS profesor, 
    p.apellido,
    COUNT(ca.id_curso) AS cursos_en_comun
FROM Estudiantes e
LEFT JOIN Calificaciones ca 
ON e.id_estudiante = ca.id_estudiante
LEFT JOIN Cursos cu 
ON ca.id_curso = cu.id_curso
LEFT JOIN Profesores p 
ON cu.id_profesor = p.id_profesor
GROUP BY e.id_estudiante, p.id_profesor
ORDER BY cursos_en_comun DESC
LIMIT 1;
