let
    db = DB_Name,
    server = "localhost:"&PortNumber,
    Source = AnalysisServices.Database(server, db, [Query="
        SELECT
            [TableID] as Table_Name,
            [Name] AS MEASURE_NAME,
            TRIM ( [Expression] ) as Formula, 
            [Description],
            [IsHidden],
            [State],
            [DataType],
            [DisplayFolder],
            [FormatString]
        FROM $SYSTEM.TMSCHEMA_MEASURES
    "]),
    Reference_Count = UDFS[refCount] ( Measure_Dependencies ),
    Max_Depth = UDFS[maxDepth] ( Measure_Dependencies, "Measure" ),
    #"Added Custom" = Table.AddColumn(Source, "DAX Expression", each [MEASURE_NAME] & " = " & [Formula], type text),
    #"Removed Columns" = Table.RemoveColumns(#"Added Custom",{"Formula"}),
    #"Merged Queries" = Table.NestedJoin(#"Removed Columns",{"MEASURE_NAME"},Reference_Count,{"Input"},"NewColumn",JoinKind.LeftOuter),
    #"Expanded NewColumn" = Table.ExpandTableColumn(#"Merged Queries", "NewColumn", {"Count"}, {"# Times Referenced"}),
    #"Merged Queries1" = Table.NestedJoin(#"Expanded NewColumn",{"MEASURE_NAME"},Max_Depth,{"Measure"},"NewColumn",JoinKind.LeftOuter),
    #"Expanded NewColumn1" = Table.ExpandTableColumn(#"Merged Queries1", "NewColumn", {"Count"}, {"Count of Inputs"})
in
    #"Expanded NewColumn1"