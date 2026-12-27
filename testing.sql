USE school_db;
SELECT
    s.student_id,
    s.student_name,
    sub.subject_name,
    g.mark
FROM grades g
JOIN students s
    ON g.student_id = s.student_id
JOIN subjects sub
    ON g.subject_id = sub.subject_id
WHERE s.student_id = 296;

SELECT
    s.student_id,
    s.student_name,
    AVG(g.mark) AS average_mark,
    RANK() OVER (
        ORDER BY AVG(g.mark) DESC
    ) AS school_rank,
    DENSE_RANK() OVER (
        ORDER BY AVG(g.mark) DESC
    ) AS dense_rank_value
FROM students s
JOIN grades g
    ON s.student_id = g.student_id
GROUP BY s.student_id, s.student_name
ORDER BY school_rank, s.student_id;

-- Test 3: Invalid mark validation

START TRANSACTION;
UPDATE grades
SET mark = 101
WHERE student_id = 296
AND subject_id = 1;
ROLLBACK;

SELECT * FROM grades
WHERE student_id = 296
AND subject_id = 1;
START TRANSACTION;
UPDATE grades
SET mark = 95
WHERE student_id = 296
AND subject_id = 1;
SELECT * FROM grade_history;
ROLLBACK;
SELECT *
FROM grades
WHERE student_id = 296
AND subject_id = 1;