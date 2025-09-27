-- generate current FY YYYYmm series
with
FYCURRENT0 ( IDX, FY, YYYY, MM, YYYYMM ) AS (
    SELECT
        0,
        0,
        CASE WHEN MONTH ( CURRENT DATE ) >= 7 THEN 
            YEAR ( CURRENT DATE )
        ELSE 
            YEAR ( CURRENT DATE ) - 1
        END,
        6,
        0
    FROM SYSIBM.SYSDUMMY1
    UNION ALL
    SELECT
        IDX + 1,
        Cast (
            CASE
                WHEN MM < 6 then 
                    YYYY
                ELSE YYYY + 1
            END
            as INT
        ),
        CASE WHEN MM = 12 THEN YYYY + 1 ELSE YYYY END,
        CASE WHEN MM = 12 THEN 1 ELSE MM + 1 END,
        CASE WHEN MM = 12 THEN YYYY + 1 ELSE YYYY END * 100
            + CASE WHEN MM = 12 THEN 1 ELSE MM + 1 END
    FROM FYCURRENT0 WHERE IDX < 12
)
-- SELECT * FROM FYSET0
,
FYCURRENT ( CIDX, CFY, CYYYY, CMM, CYYYYMM ) AS (
    SELECT * FROM FYCURRENT0 WHERE IDX > 0
)
SELECT * FROM FYCURRENT
