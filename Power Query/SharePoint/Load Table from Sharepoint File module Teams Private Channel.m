// M Snippets\Load Table from Sharepoint File.m
// Assumes that columns have been added to the sharepoint files called Table Name and Column Names

let
    sharepointRootName = "https://blackwoodsaust.sharepoint.com/sites/BullivantsBI-FieldServices",
        // https://blackwoodsaust.sharepoint.com/sites/TheBlackwoodsWay
        // https://blackwoodsaust.sharepoint.com/sites/BusinessReadinessGroup
        // https://blackwoodsaust.sharepoint.com/sites/Bullivants/SeniorLeadershipTeam

    sharepointRoot = SharePoint.Files(sharepointRootName, [ApiVersion = 15]),
    sharepointRootFolder = SharePoint.Contents(sharepointRootName, [ApiVersion = 15]),

    Source = let
    _loadFileFromSharepoint = (
        sharePointPath as ( type text meta [
            Documentation.FieldCaption = "SharePoint Path",
            Documentation.FieldDescription = "Relative to the base URL",
            Documentation.SampleValues = {"Shared Documents/System Implementation/Manufacturing/", "Shared Documents/Review Signage Files and Cleanse/System 21/"}
        ]),
        sharePointFileName as ( type text meta [
            Documentation.FieldCaption = "File name.ext",
            Documentation.FieldDescription = "The file to retrieve",
            Documentation.SampleValues = {"RAW_SI_FTESummaryBWBVDec18_20181217.xlsx"}
        ])
    ) as any meta [ Documentation.Name = "Load File from SharePoint" ];

    ] =>
    let
        sharepointFiles = sharepointRoot,
        selectedRow = Table.SelectRows( sharepointFiles,
            each [Folder Path] = sharepointRootName & "/" & sharePointPath
        ),
        selectedRow2 = Table.SelectRows( selectedRow, each [Name] = sharePointFileName ),
        selectedFile = selectedRow2{0}[Content]
    in
        selectedFile,

    _ExtractTableFromContent = (binaryContent as binary, optional tableName as text, optional columnNames as table)
        as table =>
        let
            Source = Excel.Workbook(binaryContent, null, true),
            tableName_Table =
                if tableName = null then
                    Table.SelectRows(Source, each ([Kind] = "Table"))
                else
                    Source{[Item=tableName,Kind="Table"]}[Data]
        in
            tableName_Table,

    _loadTableFromSharepointFile = (
        sharepointPath as text, // Shared Documents/System Implementation/Manufacturing/
                                // Shared Documents/Review Signage Files and Cleanse/System 21/
        fileName as text,       // RAW_SI_FTESummaryBWBVDec18_20181217.xlsx
        optional tableName as text,
        optional columnTypes
    ) as record =>
    let
        targetFile = _loadFileFromSharepoint ( sharepointPath, fileName),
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
                    selectedTable = _ExtractTableFromContent(targetFile, _tableName),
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
    [
        sharepointRootFolder = sharepointRootFolder,
        sharepointRoot = sharepointRoot,
        loadFileFromSharepoint = _loadFileFromSharepoint,
        ExtractTableFromContent = _ExtractTableFromContent,
        loadTableFromSharepointFile = _loadTableFromSharepointFile
    ]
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