SELECT Department, Employee, Salary
FROM
(
    SELECT
        d.name      AS [Department],
        e.name      AS [Employee],
        e.Salary,
        DENSE_RANK() OVER (
            PARTITION BY departmentId
            ORDER BY salary DESC
        ) AS [rn] 
    FROM Employee e
    JOIN Department d ON d.id = e.departmentId 
)ed
WHERE ed.rn <= 3;