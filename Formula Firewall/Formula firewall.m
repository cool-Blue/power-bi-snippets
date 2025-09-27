let
    dataSource = Odbc.DataSource ( "dsn=BLP800CFBL" ),
    d0 = yyyymmdd(#"Period"{0}[From]),
    d1 = yyyymmdd(#"Period"{0}[To]),
    custGroupFlag = if CustomerGroups = "" then "--" else "/**/",
    selectedWHRegionFlag = if selectedRegionValues = "" then "--" else "/**/",
    WHregionValues = selectedRegionValues,
    selectedSalesRegionFlag = if selectedSalesRegionValues = "" then "--" else "/**/",
    SalesRegionValues = selectedSalesRegionValues,
    params = [ 
        #":from" = Text.From(d0),
        #":to" = Text.From(d1),
        #":custGroups" = custGroupFlag,
        #":selectedRegion" = WHregionValues,
        #":flagSselectedRegion" = selectedWHRegionFlag,
        #":selectedSalesRegion" = SalesRegionValues,
        #":flagSselectedSalesRegion" = selectedSalesRegionFlag
    ],
    test = Value.NativeQuery ( dataSource , #"Base Item Structure Component SQL", params ),
    sql = replaceMulti(#"Base Item Structure Component SQL", 
        {
            {":from", Text.From(d0)},
            {":to", Text.From(d1)},
            {":custGroups", CustomerGroups},
            {":custGroupFlag", custGroupFlag},
            {":selectedRegion", WHregionValues},
            {":flagSselectedRegion", selectedWHRegionFlag},
            {":selectedSalesRegion", SalesRegionValues},
            {":flagSselectedSalesRegion", selectedSalesRegionFlag}
        }
    ),
    components = Table.Buffer(Odbc.Query("dsn=BLP800CFBL", sql))
in
    components