// QueryBLP800CFBL
( fromDate as datetime, toDate as datetime, SQL as text ) as table =>
    let
        _sql = replaceMulti ( SQL,
            {
                { ":from", Text.From ( yyyymmdd ( DateTime.Date ( fromDate ) ) ) },
                { ":to", Text.From ( yyyymmdd ( DateTime.Date ( toDate ) ) ) }
            }
        ),
        Source = Odbc.Query("dsn=BLP800CFBL", _sql)
    in
        Source