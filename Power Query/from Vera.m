let
    __AS_Query__ =
        let
            RangeStart = DateTime.FromText("20220101T00:00:00"),
            RangeEnd = DateTime.FromText("20220401T00:00:00")
        in
            PolicyBased_36686F87_B3FA_4760_A613_9C6D47A37170,
    __AS_Table__ = Table.FromValue(__AS_Query__),
    __AS_Compact__ = Table.RemoveColumns(
        __AS_Table__, Table.ColumnsOfType(__AS_Table__, {type table, type record, type list})
    ),
    __AS_Effective__ = Table.TransformColumnNames(__AS_Compact__, Text.Clean),
    __M = #shared[[List.ConformToPageReader], [Graph.Nodes], [Value.Lineage]]?,
    __AS_TransformClassification__ = (value) =>
        Value.ReplaceType(
            Table.Distinct(
                List.Accumulate(
                    __M[Graph.Nodes](__M[Value.Lineage](value)),
                    #table({"ColumnName", "LabelId"}, {}),
                    (current, node) =>
                        Table.Combine(
                            {
                                current,
                                Table.SelectColumns(
                                    Table.ExpandRecordColumn(
                                        Table.SelectRows(
                                            Value.Traits(node),
                                            each
                                                ([Provider] = "SQL" or [Provider] = "MicrosoftInformationProtection")
                                                and [Identifier] = "Classification"
                                        ),
                                        "Value",
                                        {"LabelId"}
                                    ),
                                    {"ColumnName", "LabelId"},
                                    MissingField.UseNull
                                )
                            }
                        )
                )
            ),
            type table [ColumnName = nullable text, LabelId = text]
        ),
    __AS_WithClassification__ = __M[List.ConformToPageReader]({__AS_Effective__, __AS_TransformClassification__}),
    __AS_Result__ = if __M[List.ConformToPageReader] = null then __AS_Effective__ else __AS_WithClassification__
in
    __AS_Result__
