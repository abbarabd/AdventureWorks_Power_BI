CREATE OR ALTER VIEW vw_SalesOrderHeader_Clean AS
SELECT
    SalesOrderID,
    OrderDate,
    DueDate,
    ShipDate,
    CustomerID,
    TerritoryID,
    OnlineOrderFlag,
    SubTotal,
    TaxAmt,
    Freight,
    TotalDue,
    ModifiedDate
FROM Sales.SalesOrderHeader;
