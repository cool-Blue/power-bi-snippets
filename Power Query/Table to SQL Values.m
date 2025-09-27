/* C:\Users\RXS31\GIT\M Snippets\Table to SQL Values.m
    Table_to_SQL_Values
    Generate the arguments for an SQL Values clause

    For IN statement use f ( myTable, Table.ColumnNames ( myTable ) )

    @filterValues   list or table   contains the values to be inserted
    @columnName     null            get the values from the list or 1st column of the table
                    text or list    specifies the column names to get the values from
*/
(filterValues as any, optional columnName as any) as text =>
    let
        columnNameList =
            if Value.Is(columnName, type list) then
                columnName
            else
                {columnName},    // ToDo manage type not text

        filterValuesList =
            if Value.Is(filterValues, type list) then
                List.Transform ( filterValues, each "'" & Text.From(_) & "'" )
            else
                if columnName = null then
                    let
                        columnList = Table.Column(filterValues, Table.ColumnNames(filterValues){0}),
                        textList = List.Transform ( columnList, each "'" & Text.From(_) & "'" )
                    in
                        textList
                else
                    let
                        valueColumns = Table.SelectColumns(filterValues, columnNameList),
                        addCombinedColumn = Table.AddColumn(valueColumns, "______Combined",
                            each
                                Text.Combine(
                                    List.Transform(Record.ToList(_),
                                        each if _ = null then "NULL" else "'" & Text.From( _ ) & "'"
                                    ),
                                    ","
                                ),
                            type text
                        )
                    in
                        Table.Column(addCombinedColumn, "______Combined"),

        addBrackets = List.Transform(filterValuesList, each "(" & _ & ")"),
        convertToString = Text.Combine(addBrackets, ",")
    in
        convertToString