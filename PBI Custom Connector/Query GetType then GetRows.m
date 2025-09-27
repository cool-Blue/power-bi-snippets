let
    getTable = ( server as text, db as text ) as table =>
        let
            Source = Sql.Database (
                server,
                db,
                [
                    Query = "SELECT * FROM tmpsvrcustdifot WHERE [hdrinvdate] > 20210101"
                ]
            ),
            SourceSample = Sql.Database (
                server,
                db,
                [
                    Query = "SELECT TOP 1 * FROM tmpsvrcustdifot WHERE [hdrinvdate] > 20210101"
                ]
            ),
            SourceType = Value.Type ( SourceSample ),
            OverrideZeroRowFilter = Table.View (
                null,
                [
                    GetType = () => SourceType,
                    GetRows = () => Source, 
                    OnTake = ( count as number ) =>
                        if count = 0 then
                            #table ( SourceType, {} )
                        else
                            Table.FirstN ( Source, count )
                ]
            )
        in
            OverrideZeroRowFilter
    in
        getTable ( "augspdbvdb02", "VFPDBFinance" )