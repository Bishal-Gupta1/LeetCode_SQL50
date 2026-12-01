WITH PriceWithDayDiff AS
(
    SELECT product_id, new_price AS [price], d.dayDiff 
    FROM Products
    CROSS APPLY (SELECT DATEDIFF(day, change_date, '2019-08-16') AS [dayDiff])d
    WHERE d.dayDiff >= 0
),
NearestDayPrice AS
(
    SELECT product_id, MIN(dayDiff) AS [minDay]
    FROM PriceWithDayDiff
    GROUP BY product_id
)

SELECT p1.product_id, ISNULL(pd.price, 10) AS [price] 
FROM PriceWithDayDiff pd
JOIN NearestDayPrice nd ON nd.product_id = pd.product_id AND nd.minDay = pd.dayDiff
RIGHT JOIN (SELECT DISTINCT product_id FROM Products)p1 ON p1.product_id = pd.product_id