-- generate current an perv FY YYYYmm series
with
FYSET0 ( IDX, FY, YYYY, MM, YYYYMM, DIM ) AS (
    SELECT
        1,
        CASE WHEN M0 < 7 THEN Y0 ELSE Y0 + 1 END,
        Y0,
        M0,
        Y0 * 100 + M0,
        'R12'
    FROM SYSIBM.SYSDUMMY1,
        (
            SELECT
                CASE WHEN MONTH ( NOW () ) = 1 THEN
                    12
                ELSE
                    MONTH ( NOW () ) - 1
                END AS M0,
                CASE WHEN MONTH ( NOW () ) = 1 THEN
                    YEAR ( NOW () ) - 1
                ELSE
                    YEAR ( NOW () )
                END AS Y0
            FROM SYSIBM.SYSDUMMY1
        ) AS D0

    UNION ALL
    SELECT
        IDX + 1,
        Cast (
            CASE
                WHEN MM = 7 then 
                    FY - 1
                ELSE FY
            END
            as INT
        ),
        CASE WHEN MM = 1 THEN YYYY - 1 ELSE YYYY END,
        CASE WHEN MM = 1 THEN 12 ELSE MM - 1 END,
        CASE WHEN MM = 1 THEN YYYY - 1 ELSE YYYY END * 100
            + CASE WHEN MM = 1 THEN 12 ELSE MM - 1 END,
        CASE 
            WHEN IDX + 1 BETWEEN 1  AND 12 THEN 'R12'
            WHEN IDX + 1 BETWEEN 13 AND 24 THEN 'R13-24'
            WHEN IDX + 1 BETWEEN 25 AND 36 THEN 'R25-36'
            WHEN IDX + 1 BETWEEN 37 AND 48 THEN 'R37-48'
            WHEN IDX + 1 BETWEEN 49 AND 60 THEN 'R49-60'
            WHEN IDX + 1 BETWEEN 61 AND 72 THEN 'R61-72'
            WHEN IDX + 1 BETWEEN 73 AND 84 THEN 'R73-84'
            WHEN IDX + 1 BETWEEN 85 AND 96 THEN 'R85-96'
        END
    FROM FYSET0 WHERE IDX < 96
)
SELECT * FROM FYSET0
,
FYSET ( IDX, FY, YYYY, MM, YYYYMM, DIM ) AS (
    SELECT * FROM FYSET0 WHERE IDX > 0
)
SELECT * FROM FYSET

-- generate current an perv FY YYYYmm series
with
FYSET0 ( IDX, FY, YYYY, MM, YYYYMM, DIM ) AS (
    SELECT
        0,
        0,
        Cast (
            CASE
                WHEN M0 < 7 then 
                    Y0 - 8
                ELSE Y0 - 7
            END
            as INT
        ),
        CASE WHEN M0 = 1 THEN 12 ELSE M0 - 1 END,
        0,
        ' '
    FROM SYSIBM.SYSDUMMY1,
        (
            SELECT MONTH ( NOW () ) AS M0, YEAR ( NOW () ) AS Y0
            FROM SYSIBM.SYSDUMMY1
        ) AS D0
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
            + CASE WHEN MM = 12 THEN 1 ELSE MM + 1 END,
        CASE 
            WHEN IDX + 1 BETWEEN 85 AND 96 THEN 'R12'
            WHEN IDX + 1 BETWEEN 73 AND 84 THEN 'R13-24'
            WHEN IDX + 1 BETWEEN 61 AND 72 THEN 'R25-36'
            WHEN IDX + 1 BETWEEN 49 AND 60 THEN 'R37-48'
            WHEN IDX + 1 BETWEEN 37 AND 48 THEN 'R49-60'
            WHEN IDX + 1 BETWEEN 25 AND 36 THEN 'R61-72'
            WHEN IDX + 1 BETWEEN 13 AND 24 THEN 'R73-84'
            WHEN IDX + 1 BETWEEN 1  AND 12 THEN 'R85-96'
        END
    FROM FYSET0 WHERE IDX < 96
)
-- SELECT * FROM FYSET0
,
FYSET ( IDX, FY, YYYY, MM, YYYYMM, DIM ) AS (
    SELECT * FROM FYSET0 WHERE IDX > 0
)
SELECT * FROM FYSET