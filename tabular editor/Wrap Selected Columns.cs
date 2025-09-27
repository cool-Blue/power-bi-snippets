// Creates a SUM measure for every currently selected column and hide the column.
foreach(var c in Selected.Columns)
{
    var newMeasure = c.Table.AddMeasure(
        "Sum of " + c.Name,                    // Name
        "SUM(" + c.DaxObjectFullName + ")",    // DAX expression
        c.DisplayFolder                        // Display Folder
    );

    // Set the format string on the new measure:
    newMeasure.FormatString = "#,#";

    // Provide some documentation:
    newMeasure.Description = "This measure is the sum of column " + c.DaxObjectFullName;

    // Hide the base column:
    c.IsHidden = true;
}
// Creates a COUNT measure for every currently selected column and hide the column.
foreach(var c in Selected.Columns)
{
    var newMeasure = c.Table.AddMeasure(
        "Count of " + c.Name,                    // Name
        "COUNT(" + c.DaxObjectFullName + ")",    // DAX expression
        c.DisplayFolder                        // Display Folder
    );

    // Set the format string on the new measure:
    newMeasure.FormatString = "#,#";

    // Provide some documentation:
    newMeasure.Description = "This measure is the sum of column " + c.DaxObjectFullName;

    // Hide the base column:
    // c.IsHidden = true;
}
// Creates a DISTINCTCOUNT measure for every currently selected column and hide the column.
foreach(var c in Selected.Columns)
{
    var newMeasure = c.Table.AddMeasure(
        "Distinct Count of " + c.Name,                    // Name
        "DISTINCTCOUNT(" + c.DaxObjectFullName + ")",    // DAX expression
        c.DisplayFolder                        // Display Folder
    );

    // Set the format string on the new measure:
    newMeasure.FormatString = "#,#";

    // Provide some documentation:
    newMeasure.Description = "This measure is the distinct count of column " + c.DaxObjectFullName;

    // Hide the base column:
    // c.IsHidden = true;
}
// Creates a AVERAGE measure for every currently selected column and hide the column.
foreach ( var c in Selected.Columns )
{
    var newMeasure = c.Table.AddMeasure(
        "AVERAGE of " + c.Name,                    // Name
        "AVERAGE(" + c.DaxObjectFullName + ")",    // DAX expression
        c.DisplayFolder                        // Display Folder
    );

    // Set the format string on the new measure:
    newMeasure.FormatString = "#,#";

    // Provide some documentation:
    newMeasure.Description = "This measure is the AVERAGE of column " + c.DaxObjectFullName;

    // Hide the base column:
    c.IsHidden = true;
}

// Creates a SELECTEDVALUE measure for every currently selected column and hide the column.
foreach(var c in Selected.Columns)
{
    var newMeasure = c.Table.AddMeasure(
        "Selected Value " + c.Name,                    // Name
        "SELECTEDVALUE(" + c.DaxObjectFullName + ")",    // DAX expression
        c.DisplayFolder                        // Display Folder
    );

    // Set the format string on the new measure:
    // newMeasure.FormatString = "#,#";

    // Provide some documentation:
    newMeasure.Description = "This measure is the selected value of column " + c.DaxObjectFullName;
    newMeasure.FormatDax();

    // Hide the base column:
    // c.IsHidden = true;
}

// Creates a VALUES or CONCATENATEX measure for every currently selected column and hide the column.
foreach(var c in Selected.Columns)
{
    var newMeasure = c.Table.AddMeasure(
        "Selected or Concatenate " + c.Name,                    // Name
        "VAR vv = VALUES(" + c.DaxObjectFullName + ")"
        + "VAR cc = COUNTROWS(vv)"
        + " RETURN IF(cc = 1, vv, CONCATENATEX(vv, [" + c.Name + "], \", \"))",    // DAX expression        c.DisplayFolder                        // Display Folder
    );

    // Set the format string on the new measure:
    // newMeasure.FormatString = "#,#";

    // Provide some documentation:
    newMeasure.Description = "This measure is the selected value of column " + c.DaxObjectFullName;

    // Hide the base column:
    // c.IsHidden = true;
}
// Creates a VALUES or COUNT measure for every currently selected column and hide the column.
foreach(var c in Selected.Columns)
{
    var newMeasure = c.Table.AddMeasure(
        "Selected or Count " + c.Name,                    // Name
        "VAR vv = VALUES(" + c.DaxObjectFullName + ") "
        + "VAR cc = COUNTROWS(vv) "
        + "VAR hasValue = cc = 1 || ISBLANK ( cc )"
        + " RETURN IF(hasValue, vv, \"X \" & FORMAT ( cc, \"#,###\" ) )",    // DAX expression
        c.DisplayFolder                        // Display Folder
    );

    // Set the format string on the new measure:
    // newMeasure.FormatString = "#,#";

    // Provide some documentation:
    newMeasure.Description = "This measure is the selected value or distinct count of column " + c.DaxObjectFullName;

    // Hide the base column:
    // c.IsHidden = true;
}
// Creates a MAX measure for every currently selected column and hide the column.
foreach(var c in Selected.Columns)
{
    var newMeasure = c.Table.AddMeasure(
        "Max of " + c.Name,                    // Name
        "MAX(" + c.DaxObjectFullName + ")",    // DAX expression
        c.DisplayFolder                        // Display Folder
    );

    // Set the format string on the new measure:
    newMeasure.FormatString = "#,#";

    // Provide some documentation:
    newMeasure.Description = "This measure is the maximum of column " + c.DaxObjectFullName;

    // Hide the base column:
    c.IsHidden = true;
}
// Creates a MIN measure for every currently selected column and hide the column.
foreach(var c in Selected.Columns)
{
    var newMeasure = c.Table.AddMeasure(
        "Min of " + c.Name,                    // Name
        "MIN(" + c.DaxObjectFullName + ")",    // DAX expression
        c.DisplayFolder                        // Display Folder
    );

    // Set the format string on the new measure:
    newMeasure.FormatString = "#,#";

    // Provide some documentation:
    newMeasure.Description = "This measure is the minimum of column " + c.DaxObjectFullName;

    // Hide the base column:
    // c.IsHidden = true;
}
// Creates a SELECTED OR DISTINCTCOUNT measure for every currently selected column and hide the column.
foreach(var c in Selected.Columns)
{
    var newMeasure = c.Table.AddMeasure(
        "Selected or Count of " + c.Name,                    // Name
        "VAR __selected = SELECTEDVALUE ("  + c.DaxObjectFullName + " )"
        + "VAR __count = DISTINCTCOUNT ( " + c.DaxObjectFullName + " )"
        + "RETURN "
        + "    IF ( __selected = BLANK (), \"X \" & FORMAT ( __count, \"#,###\" ), __selected )",    // DAX expression
        c.DisplayFolder                        // Display Folder
    );

    // Set the format string on the new measure:
    // newMeasure.FormatString = "#,#";

    // Provide some documentation:
    newMeasure.Description = "This measure is the SELECTED OR DISTINCTCOUNT value of column " + c.DaxObjectFullName;
}
// Creates a SELECTED OR MAX measure for every currently selected column and hide the column.
foreach(var c in Selected.Columns)
{
    var newMeasure = c.Table.AddMeasure(
        "Max of " + c.Name,                    // Name
        "VAR Discnt = SELECTEDVALUE ("  + c.DaxObjectFullName + " )"
        + "VAR maxDisc = MAX ( " + c.DaxObjectFullName + " )"
        + "RETURN "
        + "    IF ( Discnt = BLANK (), maxDisc, Discnt )",    // DAX expression
        c.DisplayFolder                        // Display Folder
    );

    // Set the format string on the new measure:
    // newMeasure.FormatString = "#,#";

    // Provide some documentation:
    newMeasure.Description = "This measure is the SELECTED OR maximum value of column " + c.DaxObjectFullName;
}
// Hide selected tables
foreach(var t in Selected.Tables)
{
    // Hide the base column:
    t.IsHidden = true;
}
// Hide selected measures
foreach(var m in Selected.Measures)
{
    // Hide the base column:
    m.IsHidden = true;
}
foreach(var m in Selected.Measures)
    m.FormatDax();

// Character length
foreach(var c in Selected.Columns)
{
    var newMeasure = c.Table.AddMeasure(
        "Len of " + c.Name,                    // Name
        "VAR col = SELECTEDVALUE ("  + c.DaxObjectFullName + " )"
        + "VAR collen = MAXX ( '" + c.Table.Name + "', LEN ( [" + c.Name + "] ) )"
        + "RETURN "
        + "    IF ( col = BLANK (), collen, col )",    // DAX expression
        c.DisplayFolder                        // Display Folder
    );

    // Set the format string on the new measure:
    // newMeasure.FormatString = "#,#";

    // Provide some documentation:
    newMeasure.Description = "This measure is the character count of column " + c.DaxObjectFullName;
}

// Creates a TREATAS lookup for selected columns.
var fkey = "'Inventory'[Item]";
var pkey = "'Item Master'[Item Code]";
foreach(var c in Selected.Columns)
{
    var newMeasure = c.Table.AddMeasure(
        "Lookup " + c.Name,                    // Name
        "VAR ii =\n"
        + "    SELECTEDVALUE ( " + fkey + " )\n"
        + "VAR attribute =\n"
        + "    CALCULATE (\n"
        + "        SELECTEDVALUE ( " + c.DaxObjectFullName + " ),\n"
        + "        TREATAS ( { ii }, " + pkey + " )\n"
        + "    )\n"
        + "RETURN\n"
        + "    attribute",    // DAX expression
        c.DisplayFolder       // Display Folder
    );

    // Set the format string on the new measure:
    // newMeasure.FormatString = "#,#";

    // Provide some documentation:
    newMeasure.Description = "This measure is a lookup on " + pkey + " to " + fkey + " " + c.DaxObjectFullName;

    // Hide the base column:
    // c.IsHidden = true;
}

// Creates R12 measure of selected Measures.
foreach(var m in Selected.Measures)
{
    var newMeasure = m.Table.AddMeasure(
        "R12 " + m.Name,                    // Name
        "VAR strt = [Max of YYYYMMR12]\n"
        + "VAR fin = [Max of YYYYMM]\n"
        + "RETURN\n"
        + "    CALCULATE (\n"
        + "        " + m.DaxObjectFullName + ",\n"
        + "        FILTER ( ALL ( 'Dim Date' ), [YYYYMM] >= strt && [YYYYMM] <= fin )\n"
        + "    )\n",    // DAX expression
        m.DisplayFolder                        // Display Folder
    );

    // Set the format string on the new measure:
    newMeasure.FormatString = "#,#";

    // Provide some documentation:
    newMeasure.Description = "This measure is the R12 value of Measures " + m.DaxObjectFullName;
}
// apply calculation group
foreach(var m in Selected.Measures)
{
    var newMeasure = Model.Tables["activeTradingPartners"].AddMeasure(
        m.Name.Replace("Sum of ", ""),                    // Name
        "CALCULATE(" + m.DaxObjectFullName + ", 'Budget Allocation'[Element] = \"Months\")  * [Contribution Sales R12]",    // DAX expression
        "Budget Allocation"                        // Display Folder
    );

    // Set the format string on the new measure:
    newMeasure.FormatString = "#,#";

    // Provide some documentation:
    newMeasure.Description = "This measure looks up branch in Sales budget " + m.DaxObjectFullName;

    // Hide the base column:
    // m.IsHidden = true;
}

// replace text in selected measures
foreach(var m in Selected.Measures)
{
    var oldText = " CY";
    var newText = " Target";
    m.Expression = m.Expression.Replace(oldText, newText);
}

// replace text in selected measure name
foreach(var m in Selected.Measures)
{
    var oldText = " CY";
    var newText = " Target";
    m.Name = m.Name.Replace(oldText, newText);
}

// walk all measures
foreach(var t in Model.Tables)
{
    foreach(var m in t.Measures)
    {
        var oldText = "'Period Compare'[Name] = \"Prev FY\"";
        var newText = "'Period Compare'[Name] = \"Reference Period\"";
        m.Expression = m.Expression.Replace(oldText, newText);
    }
    foreach(var m in t.Measures)
    {
        var oldText = " CY";
        var newText = " Target";
        m.Name = m.Name.Replace(oldText, newText);
    }
}

foreach(var m in Selected.Measures)
{
    m.FormatDax();
}

foreach(var t in Model.Tables)
{
    // If it is empty, copy the measure expresion to its Description
    foreach(var m in t.Measures)
    {
        m.FormatDax();
    }
}

foreach(var t in Model.Tables)
{
    // If it is empty, copy the measure expresion to its Description
    foreach(var m in t.Measures)
    {
        // m.FormatDax();   // takes too long, do seperate pass
        if ( m.Description == "" ) {
            m.Description = m.Expression;
        }
    }
}
foreach(var t in Model.Tables)
{
    // If it is empty, copy the measure expresion to its Description
    foreach(var m in t.Measures)
    {
        // m.FormatDax();   // takes too long, do seperate pass
        m.Description = m.Expression;
    }
}
var __table = Model.Tables("BV Org");

foreach(var c in Selected.Columns)
{
    var __name = c.Name.Replace("M","T");
    var __newColumn = c.Clone();
    __newColumn.Name = __name;

}
