let
    dataSource = OleDb.DataSource("provider=IBMDA400.DataSource.1;data source=BLP400.wisbis.root.domain;initial catalog=BLP400"),
    d0 = yyyymmdd(#"Period"{0}[From]),
    d1 = yyyymmdd(#"Period"{0}[To]),
    // valsColumnsList = Table.ColumnNames(#"Reporting Hierarchy"),
    // valsColumnsAsTextList = List.Transform(valsColumnsList, each """" & _ & """"),
    // valsColumns = Text.Combine(valsColumnsAsTextList, ","),
    // vals = TableToValues(#"Reporting Hierarchy", valsColumnsList),
    // custGroupFlag = if CustomerGroups = "" then "--" else "/**/",
    // selectedRegionFlag = if selectedRegion = "" then "--" else "/**/",

    params = [ 
        #":from" = Text.From(d0),
        #":to" = Text.From(d1)/* ,
        #":ReportingHierarchyValues" = vals,
        #":ReportingHierarchyColumns" = valsColumns,
        #":rateCardValues" = Rate_Card[values],
        #":rateCardColumns" = Text.Combine(Rate_Card[columns], ","),
        #":orderStructureTypesValues" = orderStructureTypes[values],
        #":orderStructureTypesColumns" = Text.Combine(orderStructureTypes[columns], ","),
        #":custGroups" = custGroupFlag,
        #":selectedRegion" = selectedRegion,
        #":flagSselectedRegion" = selectedRegionFlag */
    ],
    accounts = Table.Buffer( Value.NativeQuery ( dataSource , Accounts_SQL, params ) ),

    #"Renamed Columns 1" = Table.RenameColumns( accounts,
        {
            {"IDITET", "Sales"}
        }
    ),
    #"Sorted Rows" = Table.Sort(#"Renamed Columns 1",{{"Sales", Order.Descending}}),
    ranked = Table.AddIndexColumn(#"Sorted Rows", "Index", 1, 1),
    
    #"Added Custom" = Table.AddColumn(ranked, "CUSTOMERGROUPS/CUSTOMER",
        each if [Cleaned Customer Group] = null then
            [Cleaned Customer Name]
        else
            [Cleaned Customer Group],
        type text
    ),
    // CUSTOMERGROUP rank
    CUSTOMERGROUPS = Table.Group ( #"Added Custom", { "CUSTOMERGROUPS/CUSTOMER" },
        {
            {"CUSTOMERGROUP Index", each List.Min ( [Index] ), Int64.Type }
        }
    ),
    #"Sorted Rows1" = Table.Sort(CUSTOMERGROUPS,{{"CUSTOMERGROUPS/CUSTOMER", Order.Ascending}}),
    mergeCUSTOMERGROUPS = Table.NestedJoin(
        #"Added Custom", {"CUSTOMERGROUPS/CUSTOMER"},
        #"Sorted Rows1", {"CUSTOMERGROUPS/CUSTOMER"},
        "CUSTOMERGROUP Inexed",
        JoinKind.LeftOuter
    ),
    #"Expanded mergeCUSTOMERGROUPS" = Table.ExpandTableColumn(
        mergeCUSTOMERGROUPS, "CUSTOMERGROUP Inexed",
        {"CUSTOMERGROUP Index"}, {"CUSTOMERGROUP Index"}
    )
in
    #"Expanded mergeCUSTOMERGROUPS"

