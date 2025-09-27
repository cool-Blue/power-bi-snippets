let
    db = DB_Name,
    server = "localhost:"&PortNumber,
    Source = AnalysisServices.Database(server, db, [Query=
    "
        SELECT 
            [TableID], 
            [Name] AS [Table],
            [Description],
            TRIM ( [QueryDefinition] ) AS [Expression],
            [State],
            [Mode],
            [DataView],
            [SystemFlags],
            [ErrorMessage]
        FROM [$system].[TMSCHEMA_PARTITIONS]
        WHERE [Type] = 2
    "]),
    #"Added Custom" = Table.AddColumn(Source, "Table Name", each Text.Trim ( Text.Split ( [Table], "-" ){0} ), type text ),
    #"Added Custom1" = Table.AddColumn(#"Added Custom", "DAX Expression", each [Table Name] & " = " & [Expression], type text ),
    #"Reordered Columns" = Table.ReorderColumns(#"Added Custom1",{"TableID", "Table Name", "DAX Expression", "Table", "Description", "Expression", "State", "Mode", "DataView", "SystemFlags", "ErrorMessage"}),
    #"Removed Columns" = Table.RemoveColumns(#"Reordered Columns",{"Table", "Expression"}),

    Column_ref_Count = UDFS[refCount] ( Calculated_Table_Dependencies ),
    Column_Max_Depth = UDFS[maxDepth] ( Calculated_Table_Dependencies, "Table" ),

    #"Merged Queries" = Table.NestedJoin(#"Removed Columns", {"Table Name"}, Column_ref_Count, {"Input"}, "NewColumn", JoinKind.LeftOuter),
    #"Expanded NewColumn" = Table.ExpandTableColumn(#"Merged Queries", "NewColumn", {"Count"}, {"# Times Referenced"}),
    #"Merged Queries1" = Table.NestedJoin(#"Expanded NewColumn", {"Table Name"}, Column_Max_Depth, {"Table"}, "NewColumn", JoinKind.LeftOuter),
    #"Expanded NewColumn1" = Table.ExpandTableColumn(#"Merged Queries1", "NewColumn", {"Count"}, {"Count of Inputs"})
in
    #"Expanded NewColumn1"