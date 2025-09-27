let
    db = DB_Name,
    server = "localhost:"&PortNumber,
    Source = AnalysisServices.Database(server, db, [Query="select#(lf)   Object,#(lf)   object_type,#(lf)   referenced_object,#(lf)   referenced_object_type#(lf)from $SYSTEM.DISCOVER_CALC_DEPENDENCY#(lf)order by object"]),
    DEPENDENCIES = Table.Distinct(Source, {"Object"})
in
    DEPENDENCIES