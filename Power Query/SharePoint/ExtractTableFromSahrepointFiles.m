// ExtractTableFromSahrepointFiles.m
// Assumes that columns have been added to the sharepoint files called Table Name and Column Names
(sharepointFiles as table,
    fileName as text,
    optional tableName as text,
    optional columnTypes,
    optional columnNames as table) as record =>
    let
        selectedRow = Table.SelectRows(sharepointFiles, each ([Name] = fileName)),
        _tableName =
            if tableName = null then
                selectedRow[Table Name]{0}
            else
                tableName,
        _columnNames = 
            if columnNames = null then
                try 
                    ExtractTableFromContent(selectedWorkBook,
                        selectedRow[Column Names]{0}
                    )
                 otherwise
                    null
            else
                columnNames,
        selectedWorkBook = selectedRow[Content]{0},
        selectedTable = ExtractTableFromContent(selectedWorkBook, _tableName),
        transformedTypes = 
            if columnTypes <> null then
                Table.TransformColumnTypes(selectedTable, columnTypes)
            else
                selectedTable,
        renamedColumns = 
            if _columnNames <> null then
                let
                    fieldNames = _columnNames,
                    renamedColumns = Table.TransformColumnNames(transformedTypes, 
                        each let
                            oldColumnName = _,
                            newColumnName = Table.SelectRows(fieldNames,
                                each [Field] = oldColumnName)[Description]{0}
                        in
                            newColumnName
                    )
                in
                    renamedColumns
        else
            transformedTypes
    in
        [theTable = renamedColumns, theColumnNames = _columnNames]