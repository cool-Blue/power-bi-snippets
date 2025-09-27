let
    db = DB_Name,
    server = "localhost:"&PortNumber,
    Source = AnalysisServices.Database(server, db, [Query=
    "
        SELECT 
            DIMENSION_NAME AS TABLE_NAME, 
            COLUMN_ID AS STRUCTURE_NAME,
            USED_SIZE,
            TABLE_ID AS HIERARCHY_ID
        FROM $SYSTEM.DISCOVER_STORAGE_TABLE_COLUMN_SEGMENTS
        WHERE LEFT ( TABLE_ID, 2 ) = 'U$'
    "])
in
    Source