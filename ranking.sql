USE school_db;

-- Compare RANK and DENSE_RANK

SELECT
    s.student_id,
    s.student_name,
    ROUND(AVG(g.mark), 2) AS average_mark,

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