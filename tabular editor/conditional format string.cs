var targetTable = Model.Tables["vtmpsvrcustdifotUnit"];      // Name of the table that should hold the measures
foreach(var m in targetTable.Measures.ToList())
{
    if ( m.Name.Contains("%") )
        m.FormatString = "0.0\\ %;(0.0)%;-%";
    else if ( m.Name.Contains("$") )
        m.FormatString = "#,0,\"  K\";(#,0,)\" K\";-";
}