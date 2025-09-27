(theTable as table) as table =>
    let
        returnTable = Table.TransformColumnNames ( theTable, each Text.AfterDelimiter ( _, "." ) )
in
    returnTable