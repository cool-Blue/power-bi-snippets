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
    )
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