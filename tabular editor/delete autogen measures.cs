// Delete all measures from the target table that have an "AUTOGEN" annotation with the value "1":
var targetTable = Model.Tables["vtmpsvrcustdifotUnit"];      // Name of the table that should hold the measures
foreach(var m in targetTable.Measures.Where(m => m.GetAnnotation("AUTOGEN") == "1").ToList())
{
    m.Delete();
}