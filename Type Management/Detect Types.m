(Table, ListOfColumnNames) =>
    let
        Table.ClassifyMixedColumnTypes.m = Table.TransformColumns(
            Table.TransformColumnTypes(
                Table, 
                List.Transform(
                    ListOfColumnNames,
                    each {_, type text}
                )
            ),
            List.Transform(
                ListOfColumnNames,
                each 
                    {
                        _ ,
                        each try Number.From(_) otherwise try Date.From(_) otherwise  try Text.From(_) otherwise _}))
    in
        Table.ClassifyMixedColumnTypes.m