let
    catalogues = catalogues[CATALOG_NAME],
    query = "SELECT * FROM $system.DBSCHEMA_TABLES WHERE TABLE_SCHEMA = 'Model'",
    Source = DMV_against_catalogue_list ( catalogues, query )
in
    Source