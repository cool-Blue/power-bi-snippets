// Define the name of the table
string measureTagsTableName = "Measure Tags";

// --- Find or Create the Calculated Table ---
// First, get the table as a base 'Table' type.
Table existingTable = Model.Tables.FirstOrDefault(t => t.Name == measureTagsTableName);
CalculatedTable measureTagsTable; // This will be our correctly-typed variable.

if (existingTable != null)
{
    // If the table exists, try to cast it to a CalculatedTable.
    measureTagsTable = existingTable as CalculatedTable;
    if (measureTagsTable == null)
    {
        // The cast failed, meaning a table with this name exists but it's not a calculated table.
        Error(string.Format("A table named '{0}' already exists but it is not a Calculated Table. Please remove or rename it before running this script.", measureTagsTableName));
        return;
    }
}
else
{
    // The table does not exist, so create it.
    // Model.AddCalculatedTable returns the correct type.
    measureTagsTable = Model.AddCalculatedTable(measureTagsTableName);
    Info(string.Format("Created table: '{0}'", measureTagsTableName));
}


// --- Build the DAX Expression ---
// Get all measures in the model that have a String DataType.
var stringMeasures = Model.AllMeasures.Where(m => m.Name.StartsWith("Selected")).ToList();

if(stringMeasures.Count == 0)
{
    // It's not an error, but good to inform the user.
    Info("No measures with a name starting with 'Selected' were found in the model. The table will be created empty.");
}

// Define column names
string measureNameCol = "MeasureName";
string isTextCol = "IsText";

// Build the DAX expression using a StringBuilder.
var daxExpression = new System.Text.StringBuilder();
daxExpression.AppendLine("DATATABLE (");
daxExpression.AppendLine(string.Format("    \"{0}\", STRING,", measureNameCol));
daxExpression.AppendLine(string.Format("    \"{0}\", BOOLEAN,", isTextCol));
daxExpression.AppendLine("    {");

// Add each string measure to the DATATABLE rows.
for (int i = 0; i < stringMeasures.Count; i++)
{
    var measure = stringMeasures[i];
    string measureNameLiteral = "\"" + measure.Name.Replace("\"", "\"\"") + "\"";
    string lineEnding = (i < stringMeasures.Count - 1) ? "," : "";

    daxExpression.AppendLine(string.Format("        {{ {0}, TRUE }}{1}", measureNameLiteral, lineEnding));
}

daxExpression.AppendLine("    }");
daxExpression.AppendLine(")");


// --- Assign the Expression to the Calculated Table ---
// Now, this assignment will work because 'measureTagsTable' is a CalculatedTable.
measureTagsTable.Expression = daxExpression.ToString();

Info(string.Format("Successfully updated '{0}' with {1} text-based measures.", measureTagsTableName, stringMeasures.Count));