CREATE OR ALTER VIEW vw_PurchaseOrderHeader_Clean AS
SELECT
    PurchaseOrderID,
    VendorID,
    EmployeeID,
    OrderDate,
    ShipDate,
    SubTotal,
    TaxAmt,
    Freight,
    TotalDue
FROM Purchasing.PurchaseOrderHeader;
