let
    db = DB_Name,
    server = "localhost:"&PortNumber,
    Source = AnalysisServices.Database(server, db, [Query=
    "SELECT
        DIMENSION_NAME AS TABLE_NAME, 
        COLUMN_ID AS COLUMN_ID, 
        ATTRIBUTE_NAME AS COLUMN_NAME, 
        DATATYPE AS [Data Type],
        DICTIONARY_SIZE AS DICTIONARY_SIZE_BYTES,
        COLUMN_ENCODING AS COLUMN_ENCODING_INT
    FROM  $SYSTEM.DISCOVER_STORAGE_TABLE_COLUMNS
    WHERE COLUMN_TYPE = 'BASIC_DATA'
    "])
in
    Source