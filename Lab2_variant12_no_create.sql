-- 1
SELECT *
FROM teachers
WHERE education NOT ILIKE '%высшее%'
AND experience_years BETWEEN 3 AND 10;

-- 2
SELECT DISTINCT t.*
FROM teachers t
JOIN workload w ON t.teacher_id = w.teacher_id
WHERE t.last_name ~* '^[АБВГДЕЁЖЗИЙК]'
AND w.hourly_rate >= 150;

-- 3
INSERT INTO teachers_lab2
SELECT DISTINCT t.*
FROM teachers t
JOIN workload w ON t.teacher_id = w.teacher_id
WHERE t.last_name ~* '^[АБВГДЕЁЖЗИЙК]'
AND w.hourly_rate >= 150;

-- 4
INSERT INTO teachers_lab2
SELECT *
FROM teachers
WHERE education NOT ILIKE '%высшее%'
AND experience_years BETWEEN 3 AND 10;

-- 5
UPDATE teachers_lab2
SET phone_number = REGEXP_REPLACE(
    phone_number,
    '^(\+7|8)?([ ()-]*)499',
    '\1\2' || '495'
)
WHERE phone_number ~ '^(\+7|8)?[ ()-]*499';

-- 6
DELETE FROM teachers_lab2
WHERE phone_number IS NULL
OR TRIM(phone_number) = '';

-- 7
SELECT
    t.teacher_id,
    t.last_name,
    t.first_name,
    COUNT(DISTINCT w.discipline_id) AS discipline_count,
    ROUND(AVG(w.hourly_rate)::numeric, 2) AS average_rate
FROM teachers t
LEFT JOIN workload w ON t.teacher_id = w.teacher_id
GROUP BY t.teacher_id, t.last_name, t.first_name;
