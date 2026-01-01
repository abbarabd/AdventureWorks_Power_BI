CREATE OR ALTER VIEW vw_DimDepartment AS
SELECT
    DepartmentID,
    Name AS DepartmentName,
    GroupName
FROM HumanResources.Department;
