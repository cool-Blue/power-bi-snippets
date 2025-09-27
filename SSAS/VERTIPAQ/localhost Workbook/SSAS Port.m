// Developed by Matt Allington from http://exceleratorbi.com.au
let
    Source = #"File Location"
in
    if Source <> null then
        let
            #"Filtered Rows" = Table.SelectRows(Source, each ([Name] = "msmdsrv.port.txt")),
            #"Removed Other Columns" = Table.SelectColumns(#"Filtered Rows",{"Content"}),
            #"Combined Binaries" = Binary.Combine(#"Removed Other Columns"[Content]),
            #"Imported Text" = Table.FromColumns({Lines.FromBinary(#"Combined Binaries",null,null,1252)}),
            #"Renamed Columns" = Table.RenameColumns(#"Imported Text",{{"Column1", "Value"}}),
            #"Added Custom" = Table.AddColumn(#"Renamed Columns", "Parameter", each "Port"),
            #"Reordered Columns" = Table.ReorderColumns(#"Added Custom",{"Parameter", "Value"}),
            #"Cleaned Text" = Table.TransformColumns(#"Reordered Columns",{{"Value", Text.Clean}})
        in
            #"Cleaned Text"
    else #table ( ConnectionTableColumnNames, { {ExpectedValues[Parameter]{0}, null } } )