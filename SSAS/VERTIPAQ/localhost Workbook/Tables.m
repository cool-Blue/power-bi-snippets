let
    db = DB_Name,
    server = "localhost:"&PortNumber,
    Source = AnalysisServices.Database(server, db, [Query=
    "
        SELECT 
            DIMENSION_NAME AS TABLE_NAME, 
        TABLE_ID AS TABLE_ID,
            ROWS_COUNT AS ROWS_IN_TABLE
        FROM  $SYSTEM.DISCOVER_STORAGE_TABLES
        WHERE RIGHT ( LEFT ( TABLE_ID, 2 ), 1 ) <> '$'
        ORDER BY DIMENSION_NAME
    "])
in
    Source