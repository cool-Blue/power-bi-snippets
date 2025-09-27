let
    db = DB_Name,
    server = "localhost:"&PortNumber,
    Source = AnalysisServices.Database(server, db, [Query=
    "
        SELECT
            DIMENSION_NAME AS TABLE_NAME, 
            TABLE_ID AS COLUMN_HIERARCHY_ID,
            ROWS_COUNT - 3 AS COLUMN_CARDINALITY
        FROM $SYSTEM.DISCOVER_STORAGE_TABLES
        WHERE LEFT ( TABLE_ID, 2 ) = 'H$'
        ORDER BY TABLE_ID
    "])
in
    Source