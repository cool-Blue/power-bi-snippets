let
    Source = Excel.CurrentWorkbook(){[Name="VSTS_98690161_c27f_4e6d_a6fb_b94058ee2dc4"]}[Content],
    #"Changed Type" = Table.TransformColumnTypes(Source,
        {
            {"ID", Int64.Type},
            {"Work Item Type", type text},
            {"Title 1", type text},
            {"Title 2", type text},
            {"Title 3", type text},
            {"Title 4", type text},
            {"Description", type text},
            {"Tags", type text}
        }
    ),
    #"Filled Down" = Table.FillDown(#"Changed Type",{"Title 1", "Title 2", "Title 3", "Title 4"})
in
    #"Filled Down"