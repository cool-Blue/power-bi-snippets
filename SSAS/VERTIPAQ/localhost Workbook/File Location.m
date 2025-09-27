// Developed by Matt Allington from http://exceleratorbi.com.au
// Returns the files in the most recently accessed workspace
let
   
   // Source = Folder.Files("C:\Users\matt\AppData\Local\Microsoft\Power BI Desktop\AnalysisServicesWorkspaces")

    Source = Excel.CurrentWorkbook(){[Name="Table2"]}[Content],
    #"Changed Type" = Table.TransformColumnTypes(Source,{{"User", type text}}),
    User = #"Changed Type"{0}[User],
    workSpaces = Folder.Contents(User),
    activeWorkspaces = Table.SelectRows(workSpaces, each 
        let
            workSpaceFiles = Folder.Files([Folder Path] & [Name]),
            db = Table.SelectRows(workSpaceFiles, each Text.Contains([Name], ".db."))
        in
            not Table.IsEmpty(db)
    ),
    // Sort to bring the most recent WS to the first row, then keep it
    #"Sorted Rows" = Table.Sort(activeWorkspaces,{{"Date accessed", Order.Descending}}),
    #"Kept First Rows" = Table.FirstN(#"Sorted Rows",1),
    latestWorkspace = let
        latestWorkSpacePath = try #"Kept First Rows"{0}[Folder Path] & #"Kept First Rows"{0}[Name] otherwise null
    in
        if latestWorkSpacePath = null then null else Folder.Files(latestWorkSpacePath)
in
    latestWorkspace