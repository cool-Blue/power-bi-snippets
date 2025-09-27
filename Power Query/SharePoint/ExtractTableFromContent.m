// M Snippets\ExtractTableFromContent.m
(binaryContent as binary, optional tableName as text, optional columnNames as table)
    as table =>
    let
        Source = Excel.Workbook(binaryContent, null, true),
        tableName_Table = 
            if tableName = null then 
                Table.SelectRows(Source, each ([Kind] = "Table"))
            else
                Source{[Item=tableName,Kind="Table"]}[Data]
    in
        tableName_Table