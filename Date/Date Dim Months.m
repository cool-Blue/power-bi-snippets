let
    Source = CreateDateDimension ( Date.From ( Text.From ( FYStartDate ) ), Date.From ( Text.From ( FYEndDate ) ) ),
    #"Changed Type" = Table.TransformColumnTypes(Source,{{"Month", type text}, {"FY", Int64.Type}}),
    #"Added Custom" = Table.AddColumn(#"Changed Type", "YYYYMM", each Int64.From ( [DateKey] / 100 ), Int64.Type ),
    #"Added OPENING" = Table.AddColumn(#"Added Custom", "YYYYMM OPENING", each #date ( Date.Year ( [Date] ), Date.Month ( [Date] ), 1 ), type date ),
    #"Added CLOSING" = Table.AddColumn(#"Added OPENING", "YYYYMM CLOSING", each Date.EndOfMonth ( [YYYYMM OPENING] ), type date ),
    #"Grouped Rows" = Table.Group(#"Added CLOSING",
        {
            "YYYYMM", "Year", "FY", "Quarter", "Fiscal Quarter", "Month", "Month Number", "Month Number Fiscal", "YYYYMM OPENING", "YYYYMM CLOSING"
        },
        {
            {"Days", each Table.RowCount(_), Int64.Type}
        }
    )
in
    #"Grouped Rows"