let
    Source = #"Columns Metadata",
    Column_ref_Count = UDFS[refCount] ( Calculated_Column_Dependencies ),
    Column_Max_Depth = UDFS[maxDepth] ( Calculated_Column_Dependencies, "Column" ),
    #"Renamed Columns" = Table.RenameColumns(Source,{{"ExplicitName", "Column"}}),
    #"Renamed Columns1" = Table.RenameColumns(#"Renamed Columns",{{"Expression", "Formula"}}),
    #"Removed Other Columns" = Table.SelectColumns(#"Renamed Columns1",{"Table", "Column", "Formula"}),
    #"Added Custom" = Table.AddColumn(#"Removed Other Columns", "DAX Expression", each [Column] & " = " & [Formula], type text),
    #"Removed Columns" = Table.RemoveColumns(#"Added Custom",{"Formula"}),
    #"Merged Queries" = Table.NestedJoin(#"Removed Columns", {"Column"}, Column_ref_Count, {"Input"}, "NewColumn", JoinKind.LeftOuter),
    #"Expanded NewColumn" = Table.ExpandTableColumn(#"Merged Queries", "NewColumn", {"Count"}, {"# Times Referenced"}),
    #"Merged Queries1" = Table.NestedJoin(#"Expanded NewColumn", {"Column"}, Column_Max_Depth, {"Column"}, "NewColumn", JoinKind.LeftOuter),
    #"Expanded NewColumn1" = Table.ExpandTableColumn(#"Merged Queries1", "NewColumn", {"Count"}, {"Count of Inputs"})
in
    #"Expanded NewColumn1"