USE test;

SELECT * FROM students;

SELECT 
    name,
    class,
    marks,
    ROW_NUMBER() OVER (ORDER BY marks DESC) AS row_num
FROM students;

SELECT 
    name,
    class,
    marks,
    RANK() OVER (ORDER BY marks DESC) AS rank_num
FROM students;

-- Top 2 students per class
SELECT 
    name,
    class,
    marks,
    DENSE_RANK() OVER (ORDER BY marks DESC) AS dense_rank1
FROM students;

-- Only topper per class
SELECT *
FROM (
    SELECT *,
           RANK() OVER (PARTITION BY class ORDER BY marks DESC) AS rnk
    FROM students
) t
WHERE rnk <= 2;

SELECT *
FROM (
    SELECT *,
           DENSE_RANK() OVER (PARTITION BY class ORDER BY marks DESC) AS drnk
    FROM students
) t
WHERE drnk = 1;

-- Assign unique position (like exam seat order)
SELECT *,
       ROW_NUMBER() OVER (ORDER BY marks DESC) AS position
FROM students;