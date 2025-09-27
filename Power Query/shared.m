let
Source = #shared,
#"Converted List to Table" = Record.ToTable(Source),
#"Added Type Column" = Table.AddColumn(#"Converted List to Table", "ValueType", each Value.Type([Value])),
#"Is this row a function?" = Table.AddColumn(#"Added Type Column", "Is Function?", each Type.Is([ValueType], type function)),
#"METADATA!" = Table.AddColumn(#"Is this row a function?", "GoodStuff", each Value.Metadata([ValueType])),
#"Show me the Metadata" = Table.ExpandRecordColumn(#"METADATA!", "GoodStuff", {"Documentation.Name", "Documentation.Description", "Documentation.LongDescription", "Documentation.Category", "Documentation.Examples", "Documentation.DisplayName", "Documentation.Caption"}, {"Documentation.Name", "Documentation.Description", "Documentation.LongDescription", "Documentation.Category", "Documentation.Examples", "Documentation.DisplayName", "Documentation.Caption"}),
#"If there is more than one example take the first one" = Table.AddColumn(#"Show me the Metadata", "Examples", each try if Type.Is(Value.Type([Documentation.Examples]), type record) then [Documentation.Examples] else List.First([Documentation.Examples]) otherwise null),
#"Show me the examples" = Table.ExpandRecordColumn(#"If there is more than one example take the first one", "Examples", {"Description", "Code", "Result"}, {"Description", "Code", "Result"}),
#"Renamed Columns" = Table.RenameColumns(#"Show me the examples",{{"Name", "Function name"}, {"Code", "Example Code"}, {"Result", "Example Output"}, {"Documentation.Description", "Short Description"}, {"Documentation.LongDescription", "Long Description"}, {"Documentation.Name", "Documentation Name"}, {"Documentation.Category", "Category"}, {"Documentation.DisplayName", "Documentation DisplayName"}, {"Documentation.Caption", "Documentation Caption"}, {"Description", "Example Description"}}),
#"Filter out non-functions" = Table.SelectRows(#"Renamed Columns", each ([#"Is Function?"] = true)),
#"Removed Columns" = Table.RemoveColumns(#"Filter out non-functions",{"Value", "ValueType", "Documentation.Examples", "Is Function?"}),
#"Added Alt Category" = Table.AddColumn(#"Removed Columns", "Alt Category", each Text.BeforeDelimiter([Function name], "."), type text),
#"Added Subcategory" = Table.AddColumn(#"Added Alt Category", "Subcategory", each Text.AfterDelimiter([Function name], "."), type text),
#"Replaced Value" = Table.ReplaceValue(#"Added Subcategory","<code>","",Replacer.ReplaceText,{"Long Description"}),
#"Replaced Value1" = Table.ReplaceValue(#"Replaced Value","</code>","",Replacer.ReplaceText,{"Long Description"}),
#"Replaced Value2" = Table.ReplaceValue(#"Replaced Value1","<ul>","",Replacer.ReplaceText,{"Long Description"}),
#"Replaced Value3" = Table.ReplaceValue(#"Replaced Value2","<li>","",Replacer.ReplaceText,{"Long Description"}),
#"Replaced Value4" = Table.ReplaceValue(#"Replaced Value3","</ul>","",Replacer.ReplaceText,{"Long Description"}),
#"Replaced Value5" = Table.ReplaceValue(#"Replaced Value4","</li>","",Replacer.ReplaceText,{"Long Description"})
in
#"Replaced Value5"