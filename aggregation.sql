USE school_db;

-- Query 1: Calculate the average mark for each student

SELECT
    s.student_id,
    s.student_name,
    ROUND(AVG(g.mark), 2) AS average_mark
FROM students s
JOIN grades g
    ON s.student_id = g.student_id
GROUP BY s.student_id, s.student_name
ORDER BY s.student_id;
-- Query 2: Calculate the total marks for each student

SELECT
    s.student_id,
    s.student_name,
    SUM(g.mark) AS total_marks
FROM students s
JOIN grades g
    ON s.student_id = g.student_id
GROUP BY s.student_id, s.student_name
ORDER BY s.student_id;
-- Query 3: Calculate the number of students in each section

SELECT
    c.grade_level,
    c.section,
    COUNT(s.student_id) AS total_students
FROM classes c
LEFT JOIN students s
    ON c.class_id = s.class_id
GROUP BY c.grade_level, c.section
ORDER BY c.grade_level, c.section;
-- Query 4: Calculate the average mark for each subject

SELECT
    sub.subject_id,
    sub.subject_name,
    ROUND(AVG(g.mark), 2) AS average_mark
FROM subjects sub
JOIN grades g
    ON sub.subject_id = g.subject_id
GROUP BY sub.subject_id, sub.subject_name
ORDER BY sub.subject_id;
-- Query 5: Find the highest mark for each subject

SELECT
    sub.subject_id,
    sub.subject_name,
    MAX(g.mark) AS highest_mark
FROM subjects sub
JOIN grades g
    ON sub.subject_id = g.subject_id
GROUP BY sub.subject_id, sub.subject_name
ORDER BY sub.subject_id;
-- Query 6: Find the lowest mark for each subject

SELECT
    sub.subject_id,
    sub.subject_name,
    MIN(g.mark) AS lowest_mark
FROM subjects sub
JOIN grades g
    ON sub.subject_id = g.subject_id
GROUP BY sub.subject_id, sub.subject_name
ORDER BY sub.subject_id;
-- Query 7: Calculate the average mark for each grade level

SELECT
    c.grade_level,
    ROUND(AVG(g.mark), 2) AS average_mark
FROM classes c
JOIN students s
    ON c.class_id = s.class_id
JOIN grades g
    ON s.student_id = g.student_id
GROUP BY c.grade_level
ORDER BY c.grade_level;
-- Query 8: Calculate the average mark for each section

SELECT
    c.grade_level,
    c.section,
    ROUND(AVG(g.mark), 2) AS average_mark
FROM classes c
JOIN students s
    ON c.class_id = s.class_id
JOIN grades g
    ON s.student_id = g.student_id
GROUP BY c.grade_level, c.section
ORDER BY c.grade_level, c.section;
-- Query 9: Find students with an average mark of 90 or higher

SELECT
    s.student_id,
    s.student_name,
    ROUND(AVG(g.mark), 2) AS average_mark
FROM students s
JOIN grades g
    ON s.student_id = g.student_id
GROUP BY s.student_id, s.student_name
HAVING AVG(g.mark) >= 90
ORDER BY average_mark DESC;
-- Query 10: Calculate the average mark for each subject
-- within each grade level

SELECT
    c.grade_level,
    sub.subject_name,
    ROUND(AVG(g.mark), 2) AS average_mark
FROM classes c
JOIN students s
    ON c.class_id = s.class_id
JOIN grades g
    ON s.student_id = g.student_id
JOIN subjects sub
    ON g.subject_id = sub.subject_id
GROUP BY c.grade_level, sub.subject_name
ORDER BY c.grade_level, sub.subject_name;