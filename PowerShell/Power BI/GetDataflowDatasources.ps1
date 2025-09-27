Get-PowerBIDataflow -WorkspaceId "ce0b22ca-f5a3-4ca0-a06a-d783abefd8f3"`
    | ForEach-Object { 
        Get-PowerBIDataflowDatasource -DataflowId $_.Id -WorkspaceId "ce0b22ca-f5a3-4ca0-a06a-d783abefd8f3"`
        | Add-Member -NotePropertyName DataflowName -NotePropertyValue $_.Name -PassThru
    }`
    | where-Object { $_.DatasourceType -eq "Extension" }`
    | Select-Object -Property DataflowName, DatasourceId -ExpandProperty ConnectionDetails `
    | Sort-Object -Property @{Expression = "DataflowName"; Ascending = $true},
                            @{Expression = "DatasourceId"; Ascending = $true} `
    | Format-table 
    | Get-Unique -asstring | Format-table