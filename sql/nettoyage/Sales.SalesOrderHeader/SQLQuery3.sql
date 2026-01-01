SELECT
  COUNT(*) AS TotalRows,
  SUM(CASE WHEN CustomerID IS NULL THEN 1 ELSE 0 END) AS NullCustomer,
  SUM(CASE WHEN OrderDate IS NULL THEN 1 ELSE 0 END) AS NullOrderDate,
  SUM(CASE WHEN TotalDue IS NULL THEN 1 ELSE 0 END) AS NullTotalDue
FROM Sales.SalesOrderHeader;
