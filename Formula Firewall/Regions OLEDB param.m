let
    d0 = #"yyyymmdd"(#"Period"{0}[From]),
    d1 = #"yyyymmdd"(#"Period"{0}[To]),
    params = [ 
        from = Text.From(d0),
        to = Text.From(d1)
    ],
    dataSource = OleDb.DataSource("provider=IBMDA400.DataSource.1;data source=BLP400.wisbis.root.domain;initial catalog=BLP400"),
    Source = Table.Buffer( Value.NativeQuery ( dataSource , Regions_SQL, params ) )
in
    Source