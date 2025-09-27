let
    db = DB_Name,
    server = "localhost:"&PortNumber,
    Source = AnalysisServices.Database(server, db, [Query=
    "
        SELECT 
            [ID] AS [TableID], 
            [Name] AS [Table],
            [DataCategory],
            [Description],
            [IsHidden],
            [SystemFlags]
        FROM $SYSTEM.TMSCHEMA_TABLES
    "])
in
    Source