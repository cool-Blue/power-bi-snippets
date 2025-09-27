if #"File Location" = null then
    #table ( ConnectionTableColumnNames, { {ExpectedValues[Parameter]{1}, null } } )
else
    let
        Source = #"File Location",
        #"Filtered Rows" = Table.SelectRows(Source, each ([Name] = "msmdsrv.port.txt")),
        #"Removed Other Columns" = Table.SelectColumns(#"Filtered Rows",{"Content"}),
        #"Combined Binaries" = Binary.Combine(#"Removed Other Columns"[Content]),
        #"Imported Text" = Table.FromColumns({Lines.FromBinary(#"Combined Binaries",null,null,1252)}),
        #"Renamed Columns" = Table.RenameColumns(#"Imported Text",{{"Column1", "Port Number"}}),
        #"Cleaned Text" = Table.TransformColumns(#"Renamed Columns",{},Text.Clean),
        Custom1 = Source,
        #"Filtered Rows1" = Table.SelectRows(Custom1, each Text.Contains([Name], ".db.")),
        #"Removed Other Columns1" = Table.SelectColumns(#"Filtered Rows1",{"Name"}),
        #"Split Column by Delimiter" = Table.SplitColumn(#"Removed Other Columns1","Name",Splitter.SplitTextByEachDelimiter({"."}, QuoteStyle.Csv, false),{"Name.1", "Name.2"}),
        #"Changed Type" = Table.TransformColumnTypes(#"Split Column by Delimiter",{{"Name.1", type text}, {"Name.2", type text}}),
        #"Removed Columns" = Table.RemoveColumns(#"Changed Type",{"Name.2"}),
        #"Renamed Columns1" = Table.RenameColumns(#"Removed Columns",{{"Name.1", "Value"}}),
        #"Added Custom" = Table.AddColumn(#"Renamed Columns1", "Parameter", each "DB"),
        #"Reordered Columns" = Table.ReorderColumns(#"Added Custom",{"Parameter", "Value"})
    in
        #"Reordered Columns"