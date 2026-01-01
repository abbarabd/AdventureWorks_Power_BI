DECLARE @StartDate DATE = '2010-01-01';
DECLARE @EndDate DATE = '2025-12-31';

WHILE @StartDate <= @EndDate
BEGIN
    INSERT INTO DimDate
    SELECT
        CONVERT(INT, FORMAT(@StartDate, 'yyyyMMdd')),
        @StartDate,
        YEAR(@StartDate),
        MONTH(@StartDate),
        DATENAME(MONTH, @StartDate),
        DATEPART(QUARTER, @StartDate),
        DAY(@StartDate),
        DATENAME(WEEKDAY, @StartDate);

    SET @StartDate = DATEADD(DAY, 1, @StartDate);
END;



DECLARE @StartDate DATE = '2010-01-01';
DECLARE @EndDate DATE = '2025-12-31';

WHILE @StartDate <= @EndDate
BEGIN
    INSERT INTO DimDate
    SELECT
        CONVERT(INT, FORMAT(@StartDate, 'yyyyMMdd')),
        @StartDate,
        YEAR(@StartDate),
        MONTH(@StartDate),
        DATENAME(MONTH, @StartDate),
        DATEPART(QUARTER, @StartDate),
        DAY(@StartDate),
        DATENAME(WEEKDAY, @StartDate);

    SET @StartDate = DATEADD(DAY, 1, @StartDate);
END;

