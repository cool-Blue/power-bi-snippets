SELECT DATE(TIMESTAMP_FORMAT(CHAR(20200101),'YYYYMMDD'))
from sysibm.sysdummy1

SELECT INT(first_day(DATE(CURRENT DATE) - 1 YEAR))
from sysibm.sysdummy1

SELECT VARCHAR_FORMAT(NOW(),'YYYYMMDD')
from sysibm.sysdummy1

SELECT VARCHAR_FORMAT(1234567,'9,999,999,999')
from sysibm.sysdummy1

SELECT DATE ( NOW () - 24 MONTHS ) AS EVENTDATE
from sysibm.sysdummy1

SELECT WEEK_ISO( '20200425' )
from sysibm.sysdummy1

WITH CTE ( A, B ) AS (
    VALUES
    ('A', 2),
    ('A', 1),
    ('B', 3),
    ('B', 1),
    ('B', 2),
    ('C', 5),
    ('C', 2)
)

SELECT
	A,
	RANK ( ) OVER ( PARTITION BY A ORDER BY A ) AS X
FROM CTE;


with dummy(id, val ) as (
    select 1, rand() from SYSIBM.SYSDUMMY1
    union all
    select id + 1, rand() from dummy where id < 100
)
select id, val from dummy

            SELECT
                Cast (
                    CASE
                        WHEN MONTH ( NOW() ) < 7 then
                            YEAR ( NOW() )
                        ELSE YEAR ( NOW() ) + 1
                    END
                    as INT
                ) as FY
            FROM SYSIBM.SYSDUMMY1

SELECT CASE WHEN HEX ( HASH_SHA256 ( 100 || '|' || '2' || '|' || '0' ) ) = HEX ( HASH_SHA256 ( 100 || '|' || '2' || '|' || '0' ) ) THEN 'SAME' ELSE 'DIFF' END FROM SYSIBM.SYSDUMMY1

SELECT DATE ( TIMESTAMP_FORMAT ( CHAR ( 19400101 ),'YYYYMMDD' ) ) FROM SYSIBM.SYSDUMMY1

SELECT VARCHAR_FORMAT ( NOW() - 48 MONTHS, 'YYYYMMDD' ) FROM SYSIBM.sysdummy1

SELECT
 CASE
 WHEN 1=1 THEN 1
 WHEN 1=1 THEN 2
 WHEN 1= 1 THEN 3
END AS test
from sysibm.sysdummy1