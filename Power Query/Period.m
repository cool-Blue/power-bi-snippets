let
    Source = Excel.CurrentWorkbook(){[Name="Period"]}[Content],
    #"Changed Type" = Table.TransformColumnTypes(Source,{{"From", type datetime}, {"To", type datetime}}),

    dd = DateTime.LocalNow(),
    d0 = if Date.From(#"Changed Type"{0}[From]) = null then Date.From(Date.StartOfMonth(dd)) else Date.From(#"Changed Type"{0}[From]),
    d1 = if Date.From(#"Changed Type"{0}[To]) = null then Date.From(Date.EndOfMonth(dd)) else Date.From(#"Changed Type"{0}[To]),
    newPeriod = Table.TransformRows(#"Changed Type", 
        each Record.TransformFields(_, {{"From", each d0}, {"To", each d1}})
    ),
    Period = Table.FromRecords(newPeriod),
    #"Changed Type2" = Table.TransformColumnTypes(Period,{{"From", type date}, {"To", type date}})
in
    #"Changed Type2"