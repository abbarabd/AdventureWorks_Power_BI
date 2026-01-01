CREATE OR ALTER VIEW vw_DimShift AS
SELECT
    ShiftID,
    Name AS ShiftName,
    StartTime,
    EndTime
FROM HumanResources.Shift;
