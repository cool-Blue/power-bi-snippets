let
    catalogues = catalogues[CATALOG_NAME],
    query = "select * from $SYSTEM.DISCOVER_POWERBI_DATASOURCES",
    Source = DMV_against_catalogue_list ( catalogues, query ),
    #"Filtered Rows1" = Table.SelectRows(Source, each Text.Contains([NAME], "dataflow")),
    #"Removed Columns" = Table.RemoveColumns(#"Filtered Rows1",{"ID", "CONNECTIONSTRING"})
in
    #"Removed Columns"