[
    refCount = ( dependencies as table ) as table =>
        let
            Source = dependencies,
            #"Removed Other Columns" = Table.SelectColumns(Source,{"Input"}),
            #"Grouped Rows" = Table.Group(#"Removed Other Columns", {"Input"}, {{"Count", each Table.RowCount(_), type number}})
        in
            #"Grouped Rows",
    maxDepth = ( dependencies as table, columnName as text ) as table =>
        let
            Source = dependencies,
            #"Removed Other Columns" = Table.SelectColumns(Source,{columnName}),
            #"Grouped Rows" = Table.Group(#"Removed Other Columns", {columnName}, {{"Count", each Table.RowCount(_), type number}})
        in
            #"Grouped Rows",
    dependencies = ( dependenciesTable as table, objectType as text, optional objectDescription as text ) as table =>
        let
            selectedObjects = Table.SelectRows ( dependenciesTable, each ( [object_type] = objectType ) ),
            colName = if objectDescription = null then objectType else objectDescription,
            #"Renamed Columns" = Table.RenameColumns(selectedObjects,{{"Object", colName}}),
            #"Reordered Columns1" = Table.ReorderColumns(#"Renamed Columns",{colName, "object_type", "referenced_object"}),
            #"Merged Queries" = Table.NestedJoin(#"Reordered Columns1",{"referenced_object"},dependenciesTable,{"Object"},"NewColumn",JoinKind.LeftOuter),
            #"Expanded NewColumn" = Table.ExpandTableColumn(#"Merged Queries", "NewColumn", {"referenced_object", "referenced_object_type"}, {"referenced_object.1", "referenced_object_type.1"}),
            #"Sorted Rows" = Table.Sort(#"Expanded NewColumn",{{colName, Order.Ascending}, {"referenced_object", Order.Ascending}}),
            #"Merged Queries1" = Table.NestedJoin(#"Sorted Rows",{"referenced_object.1"},dependenciesTable,{"Object"},"NewColumn",JoinKind.LeftOuter),
            #"Expanded NewColumn1" = Table.ExpandTableColumn(#"Merged Queries1", "NewColumn", {"referenced_object", "referenced_object_type"}, {"referenced_object.2", "referenced_object_type.2"}),
            #"Merged Queries2" = Table.NestedJoin(#"Expanded NewColumn1",{"referenced_object.2"},dependenciesTable,{"Object"},"NewColumn",JoinKind.LeftOuter),
            #"Expanded NewColumn2" = Table.ExpandTableColumn(#"Merged Queries2", "NewColumn", {"referenced_object", "referenced_object_type"}, {"referenced_object.3", "referenced_object_type.3"}),
            #"Merged Queries3" = Table.NestedJoin(#"Expanded NewColumn2",{"referenced_object.3"},dependenciesTable,{"Object"},"NewColumn",JoinKind.LeftOuter),
            #"Expanded NewColumn3" = Table.ExpandTableColumn(#"Merged Queries3", "NewColumn", {"referenced_object", "referenced_object_type"}, {"referenced_object.4", "referenced_object_type.4"}),
            #"Merged Queries4" = Table.NestedJoin(#"Expanded NewColumn3",{"referenced_object.4"},dependenciesTable,{"Object"},"NewColumn",JoinKind.LeftOuter),
            #"Expanded NewColumn4" = Table.ExpandTableColumn(#"Merged Queries4", "NewColumn", {"referenced_object", "referenced_object_type"}, {"referenced_object.5", "referenced_object_type.5"}),
            #"Renamed Columns1" = Table.RenameColumns(#"Expanded NewColumn4",{{"referenced_object", "Level 1 value"}, {"referenced_object.1", "Level 2 value"}, {"referenced_object.2", "Level 3 value"}, {"referenced_object.3", "Level 4 value"}, {"referenced_object.4", "Level 5 value"}, {"referenced_object.5", "Level 6+ value"}, {"referenced_object_type", "Level 1 type"}, {"referenced_object_type.1", "Level 2 type"}, {"referenced_object_type.2", "Level 3 type"}, {"referenced_object_type.3", "Level 4 type"}, {"referenced_object_type.4", "Level 5 type"}, {"referenced_object_type.5", "Level type 6+"}}),
            #"Added Custom" = Table.AddColumn(#"Renamed Columns1", "Level 1", each [ value = [Level 1 value], type = [Level 1 type] ], type record),
            #"Added Custom1" = Table.AddColumn(#"Added Custom", "Level 2", each [ value = [Level 2 value], type = [Level 2 type] ], type record),
            #"Added Custom2" = Table.AddColumn(#"Added Custom1", "Level 3", each [ value = [Level 3 value], type = [Level 3 type] ], type record),
            #"Added Custom3" = Table.AddColumn(#"Added Custom2", "Level 4", each [ value = [Level 4 value], type = [Level 4 type] ], type record),
            #"Added Custom4" = Table.AddColumn(#"Added Custom3", "Level 5", each [ value = [Level 5 value], type = [Level 5 type] ], type record),
            #"Added Custom5" = Table.AddColumn(#"Added Custom4", "Level 6+", each [ value = [#"Level 6+ value"], type = [#"Level 6+ type"] ], type record),
            #"Removed Columns" = Table.RemoveColumns(#"Added Custom5",{"object_type", "Level 1 value", "Level 1 type", "Level 2 value", "Level 2 type", "Level 3 value", "Level 3 type", "Level 4 value", "Level 4 type", "Level 5 value", "Level 5 type", "Level 6+ value", "Level type 6+"}),
            #"Unpivoted Other Columns" = Table.UnpivotOtherColumns(#"Removed Columns", {colName}, "Attribute", "Value"),
            #"Expanded Value" = Table.ExpandRecordColumn(#"Unpivoted Other Columns", "Value", {"value", "type"}, {"Input", "type"}),
            #"Changed Type" = Table.TransformColumnTypes(#"Expanded Value",{{"Input", type text}, {"type", type text}}),
            #"Filtered Rows" = Table.SelectRows(#"Changed Type", each ([Input] <> null))
        in
            #"Filtered Rows"
]