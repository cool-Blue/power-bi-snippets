// M Snippets\getTableColumnTypes.m
(tblGet as table) =>
let
    typetblGet = Value.Type ( tblGet ),
    NameCols = Table.ColumnNames ( tblGet ),
    colTypes = List.Transform ( NameCols,
        (x) => { x, Type.TableColumn(typetblGet, x) }
    )
in
    colTypes