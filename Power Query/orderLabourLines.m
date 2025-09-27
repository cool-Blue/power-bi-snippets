let
    Source = orderBook,
    #"Added Custom" = Table.AddColumn(Source, "Lab Item", each if [Order Struct] <> 1 then
            if [PGPGRP] = "WYL" then
                Text.Trim([Item])
            else
                null
        else
            null,
        type text
    ),
    #"Filtered Rows" = Table.SelectRows(#"Added Custom", each ([Lab Item] <> null)),
    #"Removed Other Columns" = Table.SelectColumns(#"Filtered Rows",{"Salesman", "Order type", "Handler", "Order Struct", "Order Status", "Hold", "Item Desc", "TSR", "TSR Emp No", "Order Qty", "Missing", "Amount", "Unit", "Total Cost", "Target Date Int", "Item Sector", "Account Group", "Item Group", "Item Cat 6 Code", "FOC", "WH", "Parent Item", "Manufactured", "Transaction Type", "Lab Item"}),
    #"Reordered Columns" = Table.ReorderColumns(#"Removed Other Columns",{"WH", "Order type", "FOC", "Order Struct", "Hold", "Salesman", "Handler", "Parent Item", "Missing", "Item Desc", "TSR", "TSR Emp No", "Total Cost", "Order Status", "Item Sector", "Account Group", "Item Group", "Item Cat 6 Code", "Order Qty", "Unit", "Target Date Int", "Manufactured", "Transaction Type", "Lab Item"}),
    #"Renamed Columns" = Table.RenameColumns(#"Reordered Columns",{{"Order Status", "Status"}, {"Total Cost", "LEV2COST"}, {"TSR", "TSR Name"}}),
    #"Added Custom1" = Table.AddColumn(#"Renamed Columns", "Inv Date", each null, Date.Type )
in
    #"Added Custom1"