-- Query 9
WITH customer_spend AS (
  SELECT
    e.EmployeeId,
    e.FirstName || ' ' || e.LastName AS SupportRep,
    c.CustomerId,
    c.FirstName || ' ' || c.LastName AS Customer,
    SUM(i.Total) AS LifetimeSpend
  FROM employees AS e
  JOIN customers AS c
    ON c.SupportRepId = e.EmployeeId
  JOIN invoices AS i
    ON i.CustomerId = c.CustomerId
  WHERE e.FirstName IS NOT NULL
    AND e.LastName  IS NOT NULL
    AND c.FirstName IS NOT NULL
    AND c.LastName  IS NOT NULL
    AND i.Total IS NOT NULL
  GROUP BY e.EmployeeId, SupportRep, c.CustomerId, Customer
),
ranked AS (
  SELECT
    *,
    DENSE_RANK() OVER (
      PARTITION BY EmployeeId
      ORDER BY LifetimeSpend DESC
    ) AS spend_rank
  FROM customer_spend
)
SELECT
  SupportRep,
  Customer,
  ROUND(LifetimeSpend, 2) AS LifetimeSpend,
  spend_rank
FROM ranked
WHERE spend_rank <= 3
ORDER BY SupportRep, spend_rank, LifetimeSpend DESC, Customer;
