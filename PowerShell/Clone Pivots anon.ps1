$ExcelFile = "absolute path to file\file name.xlsm"

$objExcel = New-Object -ComObject Excel.Application
$objExcel.Visible = $True
$objExcel.DisplayAlerts = $false
# Globally suppress popup asking to update links (within current instance)
$objExcel.AskToUpdateLinks = $false

# Doesn't work without the sleep
[System.Windows.Forms.Application]::DoEvents() 
Start-Sleep -Seconds 10

$WorkBook = $objExcel.Workbooks.Open($ExcelFile)  
#$WorkBook.sheets | Select-Object -Property Name  | Format-Table -AutoSize
$Sheets = $WorkBook.Sheets
$WorkSheet = $Sheets.Item(1)  
$totalNoOfRecords = ($WorkSheet.UsedRange.Rows).count 
Write-Output $totalNoOfRecords

$testSheet = $Sheets.Item("sheet name")
Write-Output $testSheet.Name
$testPivot = $testSheet.PivotTables(1)
Write-Output $testPivot.Name

$dfs = $testPivot.DataFields

ForEach ( $df in $dfs ) {
    Write-Output $df.Name
}

$WorkBook.close($false)
$objExcel.Quit()
# release the WorkSheet Com object
[System.Runtime.Interopservices.Marshal]::ReleaseComObject($WorkBook) | Out-Null
# release the Excel.Application Com object
[System.Runtime.Interopservices.Marshal]::ReleaseComObject($objExcel) | Out-Null 
# Force garbage collection
[System.GC]::Collect()
# Suspend the current thread until the thread that is processing the queue of finalizers has emptied that queue.
[System.GC]::WaitForPendingFinalizers()