CREATE OR ALTER VIEW vw_DimProduct AS
SELECT
    ProductID,
    Name AS ProductName,

    StandardCost,
    ListPrice,

    FinishedGoodsFlag,
    ProductSubcategoryID,

    SellStartDate,
    SellEndDate,

    -- Produit actif / discontinué
    CASE
        WHEN SellEndDate IS NULL THEN 1
        ELSE 0
    END AS IsActiveProduct,

    -- Produit vendable ou interne
    CASE
        WHEN ListPrice > 0 THEN 1
        ELSE 0
    END AS IsSellableProduct,

    -- Classification marketing
    CASE
        WHEN ProductSubcategoryID IS NULL THEN 'Unclassified'
        ELSE 'Classified'
    END AS ProductClassification

FROM Production.Product;
