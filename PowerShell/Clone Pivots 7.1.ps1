#[Net.ServicePointManager]::SecurityProtocol = [Net.SecurityProtocolType]::Tls12
function Write-PivotFields {
    param (
        [string]$pivotFieldsTypeName,    
        [object]$pfs
    )
    Write-Host $pivotFieldsTypeName -BackgroundColor red
    if ( $pfs -is [System.Array] ) {
        $pfs | Select-Object -Property Name, SourceCaption, Caption, DataType  | Format-Table -AutoSize        
    }
    else {
        @(for ( $i = 0; $i -lt $pfs.Count; $i++ ) { $pfs[$i] | Select-Object -Property Name, SourceCaption, Caption, DataType }) | Format-Table -AutoSize
    }
}
function Write-CommObjects {
    param (
        [string]$context
    )
    $context = "Com Objects " + $context
    Write-Host $context  -BackgroundColor red
    Get-Variable | Where-Object {$_.Value -like '*__ComObject'} | Select-Object -Property Name, Value | Format-Table -AutoSize
}

$N = [Environment]::NewLine
$existingExcelProcessCount = @(Get-Process excel -ea 0).Count
# $ExcelFile = "E:\Test\DIFOT\ASM_Reports-RGH-Mar21 - Copy.xlsb"
$ExcelFile = "G:\BV_Reporting\Kam\RANA\202104\ASM_Reports-RGH-Mar21 - Copy.xlsm"

Write-Output ("opening " + $ExcelFile)
$objExcel = New-Object -ComObject Excel.Application
$objExcel.Visible = $True
$excelProcID = Get-Process | Where-Object {$_.MainWindowHandle -eq $objExcel.HWND} | Select-Object -ExpandProperty ID
$objExcel.DisplayAlerts = $false

# Globally suppress popup asking to update links (within current instance)
$objExcel.AskToUpdateLinks = $false

# [System.Windows.Forms.Application]::DoEvents() 
Start-Sleep -Seconds 10
Write-Host "com object created" -BackgroundColor red
$WorkBook = $objExcel.Workbooks.Open($ExcelFile)  
Write-Host "opened file" -BackgroundColor red
#$WorkBook.sheets | Select-Object -Property Name  | Format-Table -AutoSize
$Sheets = $WorkBook.Sheets
$WorkSheet = $Sheets.Item(1)  
$totalNoOfRecords = ($WorkSheet.UsedRange.Rows).count 
Write-Output $totalNoOfRecords
Write-Output $N

$testSheet = $Sheets.Item("04-Sales by branch")
Write-Output $testSheet.Name
$testPivot = $testSheet.PivotTables(1)
Write-Output $testPivot.Name
$testSheet.PivotTables | Select-Object -Property Name  | Format-Table -AutoSize

Write-PivotFields -pivotFieldsTypeName "Data Fields" -pfs $testPivot.DataFields()
Write-PivotFields -pivotFieldsTypeName "Row Fields" -pfs $testPivot.RowFields()
Write-PivotFields -pivotFieldsTypeName "Column Fields" -pfs $testPivot.ColumnFields()
Write-PivotFields -pivotFieldsTypeName "Page Fields" -pfs $testPivot.PageFields()
Write-PivotFields -pivotFieldsTypeName "Pivot Fields" -pfs $testPivot.PivotFields()

Write-CommObjects -context "before quit"

Write-Host "Quit Excel" -BackgroundColor red
$WorkBook.close($false)
$objExcel.Quit()

Write-CommObjects -context "after quit"

Write-Host "remove Com Objects" -BackgroundColor red
Get-Variable | Where-Object {$_.Value -like '*__ComObject'} | ForEach-Object { Remove-Variable -Name $_.Name } | Out-Null

Write-CommObjects -context "after remove"

Write-Host "Release Com Objects" -BackgroundColor red
Get-Variable | Where-Object {$_.Value -like '*__ComObject'} | Select-Object {System.Runtime.Interopservices.Marshal]::ReleaseComObject($_)} | Out-Null

Write-CommObjects -context "after release"

# release the Excel.Application Com object
# Write-Host "Remove excel application" -BackgroundColor red
# Remove-Variable $objExcel
# Write-Host "Release excel application" -BackgroundColor red
# 'objExcel ref count = {0}' -f [System.Runtime.Interopservices.Marshal]::FinalReleaseComObject($objExcel) 
# release Com objects

# [System.Runtime.Interopservices.Marshal]::ReleaseComObject($pfs) | Out-Null
# [System.Runtime.Interopservices.Marshal]::ReleaseComObject($testPivot) | Out-Null
# [System.Runtime.Interopservices.Marshal]::ReleaseComObject($testSheet) | Out-Null
# [System.Runtime.Interopservices.Marshal]::ReleaseComObject($WorkSheet) | Out-Null
# [System.Runtime.Interopservices.Marshal]::ReleaseComObject($Sheets) | Out-Null
# [System.Runtime.Interopservices.Marshal]::ReleaseComObject($WorkBook) | Out-Null

Write-Host "Kill excel process" -BackgroundColor red
Get-Process -Id $excelProcID | Stop-Process -Force

# Force garbage collection
[System.GC]::Collect()
# Suspend the current thread until the thread that is processing the queue of finalizers has emptied that queue.
[System.GC]::WaitForPendingFinalizers()
Start-Sleep -Seconds 1
# [System.Windows.Forms.Application]::DoEvents() 
$residulauExcelProcessCount = @(Get-Process excel -ea 0).Count
'Excel process count changed from {0} to {1}' -f $existingExcelProcessCount, $residulauExcelProcessCount
# Stop-Process -n Excel