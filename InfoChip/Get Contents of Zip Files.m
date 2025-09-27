let
    zipFilePaths = List.Accumulate ( filePaths[File Path], {}, (state, folderPath) =>
        let 
            filesInFolder = Table.SelectRows ( Folder.Contents ( folderPath ), each [Extension] = ".zip" ),
            #"Removed Columns" = Table.RemoveColumns(filesInFolder,{"Date accessed", "Date modified", "Date created", "Attributes"}),
            filesInFolderPath = Table.ToRecords ( Table.AddColumn(#"Removed Columns", "File Path", each [Folder Path] & [Name], type text) )
        in
            state & filesInFolderPath
    ),
    filesInFolderContent = List.Accumulate ( zipFilePaths, null, (state, current) =>
        let
            zipFile = File.Contents ( current[File Path] ),
            zipFileContents = zipFileContents ( zipFile ),
            zipFileContentsWithName = Table.AddColumn ( zipFileContents, "Zip File", each current[Name], type text),
            zipFileContentsWithFolder = Table.AddColumn ( zipFileContentsWithName, "Folder", each current[Folder Path], type text),
            return = if state = null then
                zipFileContentsWithFolder
            else
                state & zipFileContentsWithFolder
        in
            return
        ),
    #"Reordered Columns" = Table.ReorderColumns(filesInFolderContent,{"Folder", "Zip File", "FileName", "LastModDate"}),
    #"Changed Type" = Table.TransformColumnTypes(#"Reordered Columns",
        {
            {"FileName", type text},
            {"ContentBytes", Int64.Type},
            {"LastModDate", type date}
        }
    )
in
    #"Changed Type"