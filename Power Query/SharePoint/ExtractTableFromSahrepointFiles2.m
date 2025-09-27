// ExtractTableFromSahrepointFiles2.m
// Assumes that columns have been added to the sharepoint files called Table Name and Column Names
let
    Source = (sharepointFiles as table,
    fileName as text,
    optional tableName as text,
    optional columnTypes) as record =>
        let
            selectedRow = Table.SelectRows(sharepointFiles, each ([Name] = fileName)),
            _tableName =
                if tableName = null then
                    selectedRow[Table Name]{0}
                else
                    tableName,
            selectedWorkBook = selectedRow[Content]{0},
            selectedTable = if #"ExtractTableFromContent"(selectedWorkBook, _tableName),
            transformedTypes = 
                if columnTypes <> null then
                    Table.TransformColumnTypes(selectedTable, columnTypes)
                else
                    selectedTable

        in
            [theTable = transformedTypes]
in
    Source