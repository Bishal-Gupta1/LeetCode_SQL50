SELECT 
    (
        SELECT TOP 1 salary 
        FROM (SELECT salary, DENSE_RANK() OVER (ORDER BY salary DESC) AS [rn] FROM Employee)e
        WHERE rn = 2
    ) AS [SecondHighestSalary];