( myTable as table ) as table =>
    let
        // Get the schema of the source table
        tableSchema = Table.Schema(myTable),

        // Filter the schema to get the names of columns that are of type text
        textColumns = Table.SelectRows(tableSchema, each [TypeName] = "Text.Type")[Name],

        // Create a list of trim operations for each text column
        trimOperations = List.Transform(textColumns, (columnName) => {columnName, Text.Trim, type text}),

        // Apply the trim operations to the table
        TrimmedTable = Table.TransformColumns(myTable, trimOperations)
    in
        TrimmedTable