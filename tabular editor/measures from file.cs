var measureMetadata = ReadFile(@"C:\Users\RXS31\OneDrive - Blackwoods Australia\Documents\GIT\Bullivants Data Cleansing\Snippets\tabular editor\measures.tsv");   // c:\Test\MyMeasures.tsv is a tab-separated file with a header row and 3 columns: Name, Description, Expression

// Split the file into rows by CR and LF characters:
var tsvRows = measureMetadata.Split(new[] {'\r','\n'},StringSplitOptions.RemoveEmptyEntries);

// Loop through all rows but skip the first one:
foreach(var row in tsvRows.Skip(1))
{
    var tsvColumns = row.Split('\t');       // Assume file uses tabs as column separator
    var targetTable = Model.Tables[0];      // 1st column contains Name of the table that should hold the measures
    var name = tsvColumns[1];               // 2nd column contains measure name
    var expression = tsvColumns[2];         // 3rd column contains measure expression

    // This assumes that the model does not already contain a measure with the same name (if it does, the new measure will get a numeric suffix):
    var measure = targetTable.AddMeasure(name);
    // measure.Description = description;
    measure.Expression = expression;
    measure.SetAnnotation("AUTOGEN", "1");  // Set a special annotation on the measure, so we can find it and delete it the next time the script is executed.
}