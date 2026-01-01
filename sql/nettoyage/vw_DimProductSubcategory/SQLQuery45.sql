CREATE OR ALTER VIEW vw_DimProductSubcategory AS
SELECT
    ProductSubcategoryID,
    ProductCategoryID,
    Name AS SubcategoryName
FROM Production.ProductSubcategory;
