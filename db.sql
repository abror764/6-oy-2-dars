DROP TABLE IF EXISTS kurslar;
DROP TABLE IF EXISTS talabalar;
DROP TABLE IF EXISTS oqituvchilar;

CREATE TABLE talabalar (
    student_id SERIAL PRIMARY KEY,
    full_name VARCHAR(100),
    city VARCHAR(50),
    birth_date DATE,
    grade NUMERIC(5,2)
);

CREATE TABLE kurslar (
    course_id SERIAL PRIMARY KEY,
    student_id INT REFERENCES talabalar(student_id),
    course_name VARCHAR(100),
    avg_score NUMERIC(5,2)
);

CREATE TABLE oqituvchilar (
    teacher_id SERIAL PRIMARY KEY,
    full_name VARCHAR(100),
    city VARCHAR(50),
    subject VARCHAR(100),
    avg_score NUMERIC(5,2)
);

INSERT INTO talabalar (full_name, city, birth_date, grade) VALUES
('Abrorbek Sadullayev', 'Toshkent', '2002-05-14', 89.5),
('Dilshod Raximov', 'Samarqand', '2001-11-23', 76.2),
('Madina Karimova', 'Farg''ona', '2003-03-09', 92.1);

INSERT INTO kurslar (student_id, course_name, avg_score) VALUES
(1, 'Backend Development', 88.6),
(2, 'Frontend Fundamentals', 74.2),
(3, 'Database Systems', 91.4);

INSERT INTO oqituvchilar (full_name, city, subject, avg_score) VALUES
('Shavkat Jorayev', 'Toshkent', 'Node.js', 90.5),
('Olimjon Nasirov', 'Andijon', 'PostgreSQL', 87.9),
('Zarina Mamatova', 'Namangan', 'JavaScript', 93.3);

CREATE INDEX idx_student_id ON talabalar(student_id);
CREATE INDEX idx_course_student_id ON kurslar(student_id);
CREATE INDEX idx_teacher_id ON oqituvchilar(teacher_id);

SELECT * FROM talabalar ORDER BY grade DESC;
SELECT * FROM talabalar ORDER BY grade ASC;

SELECT * FROM talabalar
OFFSET 0 LIMIT 10;

SELECT city, COUNT(*) AS student_soni
FROM talabalar
GROUP BY city;

SELECT full_name, birth_date AS "Tug'ilgan sana"
FROM talabalar;

SELECT full_name FROM talabalar
UNION
SELECT full_name FROM oqituvchilar;

SELECT course_name, AVG(avg_score) AS ortacha_baho
FROM kurslar
GROUP BY course_name
HAVING AVG(avg_score) > 80;

SELECT * FROM talabalar
WHERE (grade BETWEEN 70 AND 90)
   OR city = 'Toshkent';

SELECT * FROM talabalar
WHERE full_name ILIKE 'sh%' OR full_name ILIKE '%sh';
