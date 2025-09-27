// M Snippets\Columns Cardinality.m
( theTable as table, ignoreNull as logical ) as table =>
    let
        source = Table.Buffer ( theTable ),
        columnNames = Table.ColumnNames ( source ),
        cardinality = List.Transform ( columnNames,
            each let
                Column = _,
                _columnValues = List.Distinct ( Table.Column ( source, _ ) ),
                columnValues = if ignoreNull then _columnValues else List.RemoveNulls ( _columnValues ),
                Cardinality = List.Count ( columnValues )
            in
                [
                    Column = Column,
                    Cardinality = Cardinality,
                    Values = columnValues
                ]
        ),
        return = Table.FromRecords ( cardinality ),
        #"Changed Type" = Table.TransformColumnTypes(return,
            {
                {"Column", type text},
                {"Cardinality", Int64.Type}
            }
        ),
        #"Sorted Rows" = Table.Sort(#"Changed Type",{{"Cardinality", Order.Ascending}})
    in
        #"Sorted Rows"