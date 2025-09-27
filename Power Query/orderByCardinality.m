// M Snippets\orderByCardinality.m
// Assumes that theCardinality is already sorted 
( theTable as table, theCardinality as table ) as table =>
    let
        Source = theTable,
        cardinality = Table.Buffer ( theCardinality ),
        significantDimensions = Table.SelectRows ( cardinality, each [Cardinality] > 1 ),
        significantColumns = Table.SelectColumns ( Source, significantDimensions[Column] ),
        orderedColumns = Table.ReorderColumns (
            significantColumns,
            List.Reverse ( significantDimensions[Column] )
        )
    in
        orderedColumns