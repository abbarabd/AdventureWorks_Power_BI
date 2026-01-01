CREATE OR ALTER VIEW vw_DimEmployee AS
SELECT
    BusinessEntityID AS EmployeeID,
    JobTitle,
    ISNULL(OrganizationLevel, 0) AS OrganizationLevel,
    HireDate,
    Gender,
    CurrentFlag
FROM HumanResources.Employee;
