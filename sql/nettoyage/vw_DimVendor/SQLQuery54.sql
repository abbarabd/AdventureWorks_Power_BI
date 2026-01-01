CREATE OR ALTER VIEW vw_DimVendor AS
SELECT
    BusinessEntityID AS VendorID,
    Name AS VendorName,
    CreditRating,
    PreferredVendorStatus,
    ActiveFlag
FROM Purchasing.Vendor;
