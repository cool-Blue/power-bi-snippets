// Developed by Matt Allington from http://exceleratorbi.com.au
let
    Source = try Table.Combine({SSAS_Port, DB}) otherwise null
in 
    if Source <> null then
        let
            #"Merged Queries" = Table.NestedJoin(Source,{"Parameter"},ExpectedValues,{"Parameter"},"NewColumn",JoinKind.FullOuter),
            #"Expanded NewColumn" = Table.ExpandTableColumn(#"Merged Queries", "NewColumn", {"Parameter"}, {"NewColumn.Parameter"}),
            #"Removed Columns" = Table.RemoveColumns(#"Expanded NewColumn",{"Parameter"}),
            #"Renamed Columns" = Table.RenameColumns(#"Removed Columns",{{"NewColumn.Parameter", "Parameter"}}),
            #"Reordered Columns" = Table.ReorderColumns(#"Renamed Columns",{"Parameter", "Value"})
        in
            #"Reordered Columns"
    else
        null