//Create Date Dimension
(StartDate as date, EndDate as date)=>
    let
        //Get the number of dates that will be required for the table
        GetDateCount = Duration.Days(EndDate - StartDate) + 1,
        //Take the count of dates and turn it into a list of dates
        GetDateList = List.Dates(StartDate, GetDateCount, #duration(1,0,0,0)),
        //Convert the list into a table
        DateListToTable = Table.TransformColumnTypes(
            Table.FromList(GetDateList, 
                Splitter.SplitByNothing(), {"Date"}, null, ExtraValues.Error
            ),
            {"Date", type date}
        ),
        //Create various date attributes from the date column
        // Add DateKey Column
        DateKey = Table.AddColumn(DateListToTable, "DateKey", 
            each Int64.From(Date.ToText([Date], "YYYYMMDD")),
            Int64.Type
        ),
        //Add Year Column
        YearNumber = Table.AddColumn(DateKey, "Year", 
            each Date.Year([Date]), Int64.Type
        ),
        //Add Quarter Column
        QuarterNumber = Table.AddColumn( YearNumber , "Quarter", 
            each "Q" & Number.ToText ( Date.QuarterOfYear ( [Date] ) )
        ),
        //Add Fiscal Quarter
        FQ = Table.AddColumn ( QuarterNumber, "Fiscal Quarter",
            each "Q" & Number.ToText ( Number.Mod ( Date.QuarterOfYear( [Date] ) + 1, 4 ) + 1 ),
            type text
        ),
        //Add Month Number Column
        MonthNumber = Table.AddColumn( FQ, "Month Number", 
            each Date.Month([Date]), Int64.Type
        ),
        //Add Fiscal Month Number Column
        MonthNumberFiscal = Table.AddColumn( MonthNumber, "Month Number Fiscal", 
            each Number.Mod ( [Month Number] + 5, 12 ) + 1, Int64.Type
        ),
        //Add Month Name Column
        MonthName = Table.AddColumn(MonthNumberFiscal , "Month", 
            each Date.ToText([Date],"MMMM")
        ),
        //Add Week Number Column
        WeekNumber= Table.AddColumn(MonthName , "Week Number", 
            each Date.WeekOfYear([Date]), Int64.Type
        ),
        //Add Day Number Column
        DayNumber = Table.AddColumn(WeekNumber, "Day Number", 
            each Date.Day([Date]), Int64.Type
        ),
        //Add Day of Week Column
        DayOfWeek = Table.AddColumn(DayNumber , "Day of Week", 
            each Date.ToText([Date],"dddd")
        ),
        // Add FY Ending
        FY = Table.AddColumn(DayOfWeek, "FY", 
            each 
                let
                    fy = if [Month Number] > 6 then [Year] + 1 else [Year]
                in
                    Text.From(fy),
            type text
        ),
        // Add relative R12 data
        R12 = Table.AddColumn(FY, "R12",
            each
                Date.AddMonths ( Date.AddDays ( [Date], 1 ), -12 )
        ),
        // Add relative R12 data
        R24 = Table.AddColumn(FY, "R24",
            each
                Date.AddMonths ( Date.AddDays ( [Date], 1 ), -24 )
        ),
        // Add relative R12 data
        R36 = Table.AddColumn(FY, "R36",
            each
                Date.AddMonths ( Date.AddDays ( [Date], 1 ), -36 )
        )
    in
        FY