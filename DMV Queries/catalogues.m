// Lists all datasets in the workspace
let
    Source = DMV_Against_Table ( "BM_Dashboard", "SELECT * FROM $system.DBSCHEMA_CATALOGS"),
    #"Removed Columns" = Table.RemoveColumns(Source,{"DESCRIPTION", "ROLES", "DATE_MODIFIED", "COMPATIBILITY_LEVEL", "TYPE", "VERSION", "DATABASE_GUID", "DATE_QUERIED", "CURRENTLY_USED", "POPULARITY", "WEIGHTEDPOPULARITY", "CLIENTCACHEREFRESHPOLICY"}),
    #"Filtered Rows" = Table.SelectRows(#"Removed Columns", each ([CATALOG_NAME] <> "contacts"))
in
    #"Filtered Rows"