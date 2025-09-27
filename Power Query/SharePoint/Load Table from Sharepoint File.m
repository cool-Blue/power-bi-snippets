// M Snippets\Load Table from Sharepoint File.m
// Assumes that columns have been added to the sharepoint files called Table Name and Column Names
let
    Source = (
        sharepointRoot as text, // https://blackwoodsaust.sharepoint.com/sites/TheBlackwoodsWay
                                // https://blackwoodsaust.sharepoint.com/sites/BusinessReadinessGroup
                                // https://blackwoodsaust.sharepoint.com/sites/Bullivants/SeniorLeadershipTeam
        sharepointPath as text, // Shared Documents/System Implementation/Manufacturing/
                                // Shared Documents/Review Signage Files and Cleanse/System 21/
        fileName as text,       // RAW_SI_FTESummaryBWBVDec18_20181217.xlsx
        optional tableName as text,
        optional columnTypes
    ) as record =>
    let
        targetFile = loadFileFromSharepoint ( sharepointRoot, sharepointPath, fileName),
        _tableName =
            if tableName = null then
                try targetFile[Table Name]{0} otherwise null
            else
                tableName,
        transformedTable =
            if _tableName = null then
                null
            else
                let
                    selectedTable = #"ExtractTableFromContent"(targetFile, _tableName),
                    transformedTypes = 
                        if columnTypes <> null then
                            Table.TransformColumnTypes(selectedTable, columnTypes)
                        else
                            selectedTable
                in
                    transformedTypes
    in
        [theFile = targetFile, theTableName = _tableName, theTable = transformedTable]
in
    Source

// let
//     Table1_Table = loadTableFromSP ( fileLocation[Root], fileLocation[Path], fileLocation[File Name] )
// in
//     Table1_Table



// example usage
// let
//     Table1_Table = loadTableFromSP ( fileLocation[Root], fileLocation[Path], fileLocation[File Name] ),
//     theFile = Table1_Table[theFile][file],
//     tables = ExtractTableFromContent ( theFile[Content]{0} )
// in
//     tables