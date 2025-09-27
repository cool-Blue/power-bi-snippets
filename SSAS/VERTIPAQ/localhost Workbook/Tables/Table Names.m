let
    db = DB_Name,
    server = "localhost:"&PortNumber,
    Source = AnalysisServices.Database(server, db, [Query=
    "
        SELECT 
            RIGHT ( TABLE_SCHEMA, LEN ( TABLE_SCHEMA ) - 1 ) AS TABLE_NAME, 
            TABLE_NAME AS TABLE_ID
        FROM $SYSTEM.DBSCHEMA_TABLES
        WHERE TABLE_TYPE = 'SYSTEM TABLE'
        AND LEFT(TABLE_SCHEMA,1)='$'
    "])
in
    Source