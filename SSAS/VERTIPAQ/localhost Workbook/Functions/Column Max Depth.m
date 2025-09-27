let
    Source = Calculated_Column_Dependencies,
    #"Removed Other Columns" = Table.SelectColumns(Source,{"Column"}),
    #"Grouped Rows" = Table.Group(#"Removed Other Columns", {"Column"}, {{"Count", each Table.RowCount(_), type number}})
in
    #"Grouped Rows"