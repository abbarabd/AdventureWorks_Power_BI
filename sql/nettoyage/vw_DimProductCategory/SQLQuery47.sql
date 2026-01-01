CREATE OR ALTER VIEW vw_DimProductCategory AS
SELECT
    ProductCategoryID,
    Name AS CategoryName
FROM Production.ProductCategory;
