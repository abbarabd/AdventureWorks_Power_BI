CREATE OR ALTER VIEW vw_FactPurchases AS
SELECT
    PurchaseOrderID,
    PurchaseOrderDetailID,
    ProductID,
    OrderQty,
    UnitPrice,
    LineTotal,
    ReceivedQty,
    RejectedQty,
    StockedQty
FROM Purchasing.PurchaseOrderDetail;
