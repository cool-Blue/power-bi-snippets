// filter a table exclude rows, based on the column names and values in the columns of the filterTable

( tableToFilter as table, filterTable as table ) /* as table */ =>
    // Table.SelectRows ( tableToFilter, 
        // each let
        let
            keys = Table.ColumnNames ( filterTable ),
            filterPairs = List.Accumulate ( keys, {},
                ( filterPairs,key ) =>
                    let
                        valueList = List.Select ( Table.Column ( filterTable, key ), each _ <> "" and _ <> null )
                    in
                        List.Accumulate ( valueList, filterPairs,
                            ( pairsList, value ) => List.Combine ( { pairsList, { [key = key, value = value] } } )
                        )
            )
        in
            Table.SelectRows ( tableToFilter,
                each List.Accumulate ( filterPairs, true, 
                    ( state, filterPair ) =>
                        state and Record.Field ( _, filterPair[key] ) <> filterPair[value]
                )
            )
    // )