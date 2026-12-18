-- ==========================================
-- ЛАБОРАТОРНАЯ РАБОТА №2
-- ВАРИАНТ 12
-- ==========================================

-- 1. Выбрать всех преподавателей, не имеющих высшего
-- образования, со стажем работы от 3 до 10 лет

SELECT *
FROM teachers
WHERE education NOT ILIKE '%высшее%'
AND experience_years BETWEEN 3 AND 10;


-- 2. Выбрать всех преподавателей с фамилиями на буквы
-- от «А» до «К», оплата часа которых не ниже 150 рублей

SELECT DISTINCT t.*
FROM teachers t
JOIN workload w ON t.teacher_id = w.teacher_id
WHERE t.last_name ~* '^[АБВГДЕЁЖЗИЙК]'
AND w.hourly_rate >= 150;


-- 3. Создать таблицу, содержащую данные второго запроса
-- с указанием контактных телефонов (заполнение готовой таблицы)

INSERT INTO teachers_lab2
SELECT DISTINCT t.*
FROM teachers t
JOIN workload w ON t.teacher_id = w.teacher_id
WHERE t.last_name ~* '^[АБВГДЕЁЖЗИЙК]'
AND w.hourly_rate >= 150;


-- 4. В созданную таблицу добавить преподавателей,
-- выбранных в первом запросе

INSERT INTO teachers_lab2
SELECT *
FROM teachers
WHERE education NOT ILIKE '%высшее%'
AND experience_years BETWEEN 3 AND 10;


-- 5. В созданной таблице для всех преподавателей,
-- у которых контактный телефон содержит код 499,
-- изменить его на 495

UPDATE teachers_lab2
SET phone_number = REGEXP_REPLACE(
    phone_number,
    '^(\+7|8)?([ ()-]*)499',
    '\1\2' || '495'
)
WHERE phone_number ~ '^(\+7|8)?[ ()-]*499';


-- 6. Удалить из созданной таблицы все записи для преподавателей,
-- у которых не указан контактный телефон

DELETE FROM teachers_lab2
WHERE phone_number IS NULL
OR TRIM(phone_number) = '';


-- 7. Посчитать количество дисциплин, которые ведет
-- каждый преподаватель, и среднюю оплату часа

SELECT
    t.teacher_id,
    t.last_name,
    t.first_name,
    COUNT(DISTINCT w.discipline_id) AS discipline_count,
    ROUND(AVG(w.hourly_rate)::numeric, 2) AS average_rate
FROM teachers t
LEFT JOIN workload w ON t.teacher_id = w.teacher_id
GROUP BY t.teacher_id, t.last_name, t.first_name;
