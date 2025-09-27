// M Snippets\sumariseCardinality.m
( theTable as table, uniqueValuesThreshhold as number, optional cardinality as table ) as table =>
    let
        Source = Table.Buffer (
            if cardinality = null then columnsCardinality ( theTable ) else cardinality 
        ),
        #"Extracted Values" = Table.TransformColumns( Source, 
            {
                "Values", 
                each let
                    valuesList = 
                        if List.Count ( _ ) > uniqueValuesThreshhold then
                            List.Combine ( { List.FirstN ( _, uniqueValuesThreshhold ), { " ..." } } )
                        else
                            _
                in

                    Text.Combine(List.Transform( valuesList, Text.From), ", " ),
                type text
            }
        )
    in
        #"Extracted Values"