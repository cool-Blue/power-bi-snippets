let
    Source = Calculated_Column_Dependencies,
    #"Removed Other Columns" = Table.SelectColumns(Source,{"Input"}),
    #"Grouped Rows" = Table.Group(#"Removed Other Columns", {"Input"}, {{"Count", each Table.RowCount(_), type number}})
in
    #"Grouped Rows"