-- Snippets\Formula Firewall\Regions Ranked.sql
-- ranked on R12 sales
WITH trucks ( SALWHS,HUBWHS,REGION,XXCSTS )
    AS ( VALUES 
        ( 'M01', 'NEW', 'Southern', '501'),
        ( 'M02', 'PER', 'Western', '502')
    ),
closedBranches ( SALWHS,HUBWHS,REGION,XXCSTS )
    AS ( VALUES 
        ( 'GEE', 'MEL', 'Southern', '033'),
        ( 'LAU', 'MEL', 'Southern', '052'),
        ( 'ICN', 'ICN', 'Central', '601' ),
        ( 'REV', 'NAT', 'Central', '002' )
    ),
correctionsSALWHS ( SALWHS,HUBWHS,REGION,XXCSTS )
    AS ( VALUES
        ( 'ADM', 'NAT', 'Central', '026' ),
        ( 'NWM', 'PER', 'Western', '061')
    ),
branches AS (
    SELECT
        ZCRMREGHI.SALWHS,
        CASE WHEN correctionsSALWHS.SALWHS IS NULL THEN
            ZCRMREGHI.HUBWHS
        ELSE
            correctionsSALWHS.HUBWHS
        END AS HUBWHS,

        CASE WHEN correctionsSALWHS.SALWHS IS NULL THEN
            TRIM(ZCRMREGHI.REGION)
        ELSE
            correctionsSALWHS.REGION
        END AS REGION, 

        CASE WHEN correctionsSALWHS.SALWHS IS NULL THEN
            ZCRMREGHI.XXCSTS
        ELSE
            correctionsSALWHS.XXCSTS
        END AS XXCSTS

    FROM BLP400.BLP800CFBL.ZCRMREGHI ZCRMREGHI
    LEFT OUTER JOIN correctionsSALWHS
    ON correctionsSALWHS.SALWHS = ZCRMREGHI.SALWHS

    UNION select * from trucks
    UNION select * from closedBranches
),
rankedBranches AS (
    SELECT
        SALWHS,
        HUBWHS,
        REGION,
        XXCSTS,
        IDITET,
        ROW_NUMBER () OVER ( 
            ORDER BY iditet DESC NULLS LAST ) AS "SALWHS Rank"
    FROM branches
    JOIN (
        SELECT
            SROISH.IHCSTS,
            SUM ( 
                case when SROISDPL.IDFOCC = 'N' AND idstru <> 2 then
                    (SROISDPL.IDITET *(case when SROISH.IHTYPP = 2 then -1 else 1 end))
                ELSE
                    0
                end
            ) AS iditet
        FROM BLP400.BLP800CFBL.SROISH SROISH
            LEFT OUTER JOIN BLP400.BLP800CFBL.SROISDPL SROISDPL
            ON SROISH.IHINVN = SROISDPL.IDINVN
                AND SROISH.IHORNO = SROISDPL.IDORNO
            -- Joined to Customers on Cust No.
            LEFT OUTER JOIN BLP400.BLP800CFBL.SRONAM SRONAM
            ON SROISH.IHCUNO = SRONAM.NANUM
            -- Join to Item Master
            LEFT OUTER JOIN BLP400.BLP800CFBL.SROPRG SROPRG
            ON SROPRG.pgprdc = SROISDPL.IDPRDC
        WHERE 1=1
            AND SROISDPL.IDSTRU IN ( 0, 2 )
            AND SROISH.IHIDAT > VARCHAR_FORMAT ( NOW() - 12 MONTHS, 'YYYYMMDD' )
            AND IDPGRP BETWEEN 'W' AND 'ZSR'
            AND SROISDPL.IDPGRP NOT IN ('REB', 'TAX')
            AND SROISH.IHTYPP <> 5 -- not IRO
            AND SROISH.IHMINC IN ('1','2') -- Merge invoicing Y/N
            AND SRONAM.NANCA1 <> 'I15'
        GROUP BY
            SROISH.IHCSTS
    ) sales ON 1=1
        AND sales.IHCSTS = XXCSTS
    
) SELECT * FROM rankedBranches order by "SALWHS Rank"