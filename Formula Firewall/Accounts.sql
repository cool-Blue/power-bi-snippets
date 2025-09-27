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
)
SELECT 
    TRIM(NANUM) as NANUM,
    TRIM ( NANAME ) AS NANAME,
    REGEXP_REPLACE (
        UPPER ( TRIM ( NANAME )),
        '(AUSTRALIA|\(AUSTRALIA\)|\(AUST\)|AUST|(AUS)|AUS|\.|&|PL|AND|PTY|LTD|PTY\.|LTD\.|\(|\)|LIMITED|P\/L)',
        '', 1
    ) AS "Cleaned Customer Name",
    NATYPP,
    NASTAT,
    REGION,
    SALWHS,
    NOSALE AS "Sales Signature",
	TRIM(
        REGEXP_REPLACE(
            REGEXP_REPLACE(
                CTNAME, '^\w{3}\s(.+)\s', '$1', 1, 1
            ),
            '\s\w{1,2}\s*$', '', 1, 1
        )
    ) AS "Sales Agent Name",
    CTCSTS as "Cost centre",
    NACRDT AS "Creation date",
    NACREG,
    NAPOCD,
    NATREG,
    NACOUN	as "Country",
    REGEXP_REPLACE(
        REGEXP_REPLACE(
            SROCTLC2.CTNCT2,
            '^Cus.+?([A-Z].*?)(\s+\w\d\d\d\d)?', '$1'
            , 1, 1, 'c'
        ),
        '\s+\w\d\d\d\d$', '', 1, 1
     ) as BusPartnerCat2D,
    NULLIF ( TRIM ( Z2oCustgrp.S1GRP ), '' ) AS CustomerGroup,
    NANCA3,
    REGEXP_REPLACE (
            UPPER ( NULLIF ( TRIM ( Z2oCustgrp.S1GRP ), '' ) ),
        '(AUSTRALIA|\(AUSTRALIA\)|\(AUST\)|AUST|(AUS)|AUS|\.|&|PL|AND|PTY|LTD|PTY\.|LTD\.|\(|\)|LIMITED|P\/L)',
        '', 1
    ) AS "Cleaned Customer Group",
    REGEXP_REPLACE (
        SROCTLC3.CTNCT3,
        '(^.*)\s*(\d{6})',
        '$1', 1, 1
    ) AS "Cat 3 Group Name",
    CASE WHEN REGEXP_LIKE ( SROCTLC3.CTNCT3, '(^.*)\s*(\d{6})' ) THEN
        REGEXP_REPLACE (
            SROCTLC3.CTNCT3,
            '(^.*)\s*(\d{6})',
            '$2', 1, 1
        )
    END AS "Cat 3 Group YYYYMM",
    CASE WHEN Z2OCUSTSEG.S1LSEG = '' then
        NULL
    ELSE
        Z2OCUSTSEG.S1LSEG
    END AS "Segment",
    iditet

FROM BLP400.BLP800CFBL.sronam sronam
left outer join BLP400.BLP800CFBL.sronoi  SRONOI
    on sronam.NANUM = SRONOI.nonum
-- Sales Agents
LEFT OUTER JOIN BLP400.BLP800CFBL.SROCTLSD SROCTLSD
ON TRIM(CTSIGN) = TRIM( NOSALE )
-- customer groups  
Left outer join kfs00.Z2oCustgrp Z2oCustgrp
on sronam.NANUM = Z2oCustgrp.S1NUM

LEFT OUTER JOIN BLP400.BLP800CFBL.SROCTLC2 SROCTLC2
    ON SRONAM.NANCA2 = SROCTLC2.CTNCA2

LEFT OUTER JOIN BLP400.BLP800CFBL.SROCTLC3 SROCTLC3
    ON SRONAM.NANCA3 = SROCTLC3.CTNCA3

LEFT OUTER JOIN BLP400.BLP800CFBL.Z2OCUSTSEG Z2OCUSTSEG
    ON sronam.NANUM = Z2OCUSTSEG.S1NUM

LEFT OUTER JOIN branches
ON CTCSTS = XXCSTS
-- for sorting
LEFT OUTER JOIN (
    SELECT
        SROISH.IHCUNO,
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
        left outer join BLP400.BLP800CFBL.sronoi  SRONOI
            on sronam.NANUM = SRONOI.nonum
        -- Sales Agents
        LEFT OUTER JOIN BLP400.BLP800CFBL.SROCTLSD SROCTLSD
        ON TRIM(CTSIGN) = TRIM( NOSALE )
        LEFT OUTER JOIN branches
        ON CTCSTS = XXCSTS
        -- Item Master
        LEFT OUTER JOIN BLP400.BLP800CFBL.SROPRG SROPRG
        ON SROPRG.pgprdc = SROISDPL.IDPRDC
    WHERE 1=1
        AND NASTAT <> 'D'
        AND NATYPP IN( 1, 3 )    -- External Customers and IROs
    -- :custGroupFlag    AND SRONAM.NANCA3 IN :custGroups
    -- :flagSselectedRegion AND branches.REGION IN :selectedRegion        
        AND SROISH.IHIDAT BETWEEN :from AND :to 
        AND IDPGRP BETWEEN 'W' AND 'ZSR'
        AND SROISDPL.IDPGRP NOT IN ('REB', 'TAX')
        AND SROISH.IHTYPP <> 5 -- not IRO
        AND SROISH.IHMINC IN ('1','2') -- Merge invoicing Y/N
        AND SRONAM.NANCA1 <> 'I15'
    GROUP BY
        SROISH.IHCUNO
) sales ON sales.IHCUNO = SRONAM.NANUM

WHERE 1=1
    AND iditet > 0
    AND NASTAT <> 'D'
    AND NATYPP IN( 1, 3 )    -- External Customers and IROs
-- :custGroupFlag    AND SRONAM.NANCA3 IN :custGroups
-- :flagSselectedRegion AND branches.REGION IN :selectedRegion