let
    catalogues = catalogues[CATALOG_NAME],
    query = "select * from $SYSTEM.MDSCHEMA_CUBES",
    Source = DMV_against_catalogue_list ( catalogues, query )
in
    Source