let

    // M Snippets\Load file from Sharepoint.m
    // sub-site is added to the root url
    GetFile =
        (
            sharepointRoot as text,     // https://blackwoodsaust.sharepoint.com/sites/TheBlackwoodsWay
                                        // https://blackwoodsaust.sharepoint.com/sites/BusinessReadinessGroup
                                        // https://blackwoodsaust.sharepoint.com/sites/Bullivants/SeniorLeadershipTeam
            sharePointPath as text,     // Shared Documents/System Implementation/Manufacturing/
                                        // Shared Documents/Review Signage Files and Cleanse/System 21/
            sharePointFileName as text  // RAW_SI_FTESummaryBWBVDec18_20181217.xlsx
        ) as any =>
        let
            sharepointFiles = SharePoint.Files(sharepointRoot, [ApiVersion = 15]),
            selectedRow = Table.SelectRows( sharepointFiles, 
                each [Folder Path] = sharepointRoot & "/" & sharePointPath
            ),
            selectedRow2 = Table.SelectRows( selectedRow, each [Name] = sharePointFileName ),
            selectedFile = selectedRow2{0}[Content]
        in
            selectedFile

    // ExtractTableFromSahrepointFiles2.m
    // Assumes that columns have been added to the sharepoint files called Table Name and Column Names
    GetTable = 
        (
            sharepointFiles as table,
            fileName as text,
            optional tableName as text,
            optional columnTypes
        ) as record =>
        let
            selectedRow = Table.SelectRows(sharepointFiles, each ([Name] = fileName)),
            _tableName =
                if tableName = null then
                    selectedRow[Table Name]{0}
                else
                    tableName,
            selectedWorkBook = selectedRow[Content]{0},
            selectedTable = if #"ExtractTableFromContent"(selectedWorkBook, _tableName),
            transformedTypes = 
                if columnTypes <> null then
                    Table.TransformColumnTypes(selectedTable, columnTypes)
                else
                    selectedTable
        in
            [theTable = transformedTypes]
in
    Source