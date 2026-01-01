CREATE OR ALTER VIEW vw_DimPerson AS
SELECT
    BusinessEntityID,
    PersonType,
    FirstName,
    LastName
FROM Person.Person;
