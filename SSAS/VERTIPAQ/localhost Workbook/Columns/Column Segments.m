let
    db = DB_Name,
    server = "localhost:"&PortNumber,
    Source = AnalysisServices.Database(server, db, [Query=
    "
        SELECT 
            DIMENSION_NAME AS TABLE_NAME, 
            PARTITION_NAME, 
            COLUMN_ID AS COLUMN_NAME, 
            SEGMENT_NUMBER, 
            TABLE_PARTITION_NUMBER, 
            RECORDS_COUNT AS SEGMENT_ROWS,
            USED_SIZE,
            COMPRESSION_TYPE,
            BITS_COUNT,
            BOOKMARK_BITS_COUNT,
            VERTIPAQ_STATE
        FROM $SYSTEM.DISCOVER_STORAGE_TABLE_COLUMN_SEGMENTS
        WHERE RIGHT ( LEFT ( TABLE_ID, 2 ), 1 ) <> '$'
    "])
in
    Source