// M Snippets\Load file from Sharepoint.m
// sub-site is added to the root url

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