let
    db = DB_Name,
    server = "localhost:"&PortNumber,
    Source = AnalysisServices.Database(server, db, [Query="
        SELECT    
            [ID] AS [RelationshipID],
            [FromTableID],
            [FromColumnID],
            [FromCardinality] AS [FromCardinalityType],
            [ToTableID],
            [ToColumnID],
            [ToCardinality] AS [ToCardinalityType],
            [IsActive] AS [Active],
            [CrossFilteringBehavior],
            [JoinOnDateBehavior],
            [RelyOnReferentialIntegrity],
            [SecurityFilteringBehavior],
            [State]
        FROM $SYSTEM.TMSCHEMA_RELATIONSHIPS
    "])
in
    Source