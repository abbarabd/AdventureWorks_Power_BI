CREATE OR ALTER VIEW vw_DimCustomer AS
SELECT
    CustomerID,
    PersonID,
    StoreID,
    TerritoryID,
    CASE
        WHEN PersonID IS NOT NULL THEN 'Individual'
        WHEN StoreID IS NOT NULL THEN 'Corporate'
        ELSE 'Unknown'
    END AS CustomerType
FROM Sales.Customer;
