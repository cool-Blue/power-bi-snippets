let
    accounts = Table.Buffer(Odbc.Query("dsn=BLP800CFBL", Accounts_SQL1)),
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