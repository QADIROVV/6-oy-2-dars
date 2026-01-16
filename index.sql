-- talabalar

CREATE DATABASE university;

\c university

DROP TABLE IF EXISTS talabalar;

CREATE TABLE talabalar (
    student_id SERIAL PRIMARY KEY,
    full_name VARCHAR(100),
    city VARCHAR(50),
    birth_date DATE,
    grade INT,
    course VARCHAR(50)
);


INSERT INTO talabalar (full_name, city, birth_date, grade, course) VALUES
('Shahriyor Qadirov', 'Xorazm', '03.10.2011', 85, 'Math'),
('Aziz', 'Xorazm', '03.10.2011', 78, 'IT'),
('sevgila', 'Xorazm', '03.10.2011', 92, 'Math'),
('boburmirzo', 'Xorazm', '03.10.2011', 88, 'English'),
('boltaboy', 'Xorazm', '03.10.2011', 70, 'IT'),
('nodir', 'Xorazm', '03.10.2011', 95, 'English');

CREATE INDEX idx_student_id

ON talabalar(student_id);

SELECT * FROM talabalar
ORDER BY grade DESC;

SELECT * FROM talabalar
ORDER BY grade ASC;

SELECT * FROM talabalar
ORDER BY student_id
LIMIT 10 OFFSET 4;

SELECT full_name, birth_date AS tugilgan_sana
FROM talabalar;

SELECT full_name FROM talabalar WHERE course = 'Math'
UNION
SELECT full_name FROM talabalar WHERE course = 'IT';


SELECT course, AVG(grade) AS avg_grade
FROM talabalar
GROUP BY course
HAVING AVG(grade) > 80;


SELECT * FROM talabalar
WHERE (grade BETWEEN 70 AND 90)
   OR city = 'Tashkent';


SELECT * FROM talabalar
WHERE full_name ILIKE 'sh%'
   OR full_name ILIKE '%sh';


-- talabalar
   DROP TABLE IF EXISTS talabalar;


   CREATE TABLE talabalar (
    student_id SERIAL PRIMARY KEY,
    full_name VARCHAR(100),
    age INT,
    city VARCHAR(50),
    grade INT,
    course VARCHAR(50)
);


INSERT INTO talabalar (full_name, age, city, grade, course) VALUES
('Aziz', 19, 'Samarkand', 90, 'Math'),
('Shahriyor Qadirov', 18, 'Tashkent', 88, 'IT'),
('sevgila', 21, 'Khorezm', 75, 'Math'),
('boburmirzo\''rayev', 22, 'Bukhara', 95, 'English'),
('', 20, 'Samarkand', 82, 'IT');

-- oqituvchilar

DROP TABLE IF EXISTS oqituvchilar;


CREATE TABLE oqituvchilar (
    teacher_id SERIAL PRIMARY KEY,
    full_name VARCHAR(100),
    age INT,
    city VARCHAR(50),
    subject VARCHAR(50)
);


INSERT INTO oqituvchilar (full_name, age, city, subject) VALUES
('Rustam Karimov', 35, 'Xorazm', 'Math'),
('Rahima Aliyeva', 42, 'Xorazm', 'IT'),
('Sardor Nematov', 38, 'Xorazm', 'English'),
('Ravshan Qodirov', 45, 'Xorazm', 'Math'),
('Dilnoza Umarova', 33, 'Xorazm', 'IT');


CREATE INDEX idx_student_id ON talabalar(student_id);
CREATE INDEX idx_teacher_id ON oqituvchilar(teacher_id);


SELECT full_name, grade, course
FROM talabalar
WHERE course = 'Math'
ORDER BY grade DESC
LIMIT 10;


SELECT course, AVG(grade) AS avg_grade
FROM talabalar
GROUP BY course
HAVING AVG(grade) > 85;


SELECT full_name, city, 'talaba' AS shaxs_turi
FROM talabalar
UNION


SELECT full_name, city, 'oqituvchi' AS shaxs_turi
FROM oqituvchilar;


SELECT * FROM talabalar
WHERE (age BETWEEN 18 AND 25)
   OR city = 'Samarkand'
   OR city = 'Khorezm';


SELECT * FROM talabalar
WHERE full_name LIKE '%r';


SELECT * FROM oqituvchilar
WHERE full_name ILIKE 'r%';


SELECT * FROM oqituvchilar
ORDER BY teacher_id
LIMIT 5 OFFSET 19;





