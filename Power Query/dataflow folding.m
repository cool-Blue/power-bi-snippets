let
    Source = PowerPlatform.Dataflows(null),
    Workspaces = Source{[Id="Workspaces"]}[Data],
    #"ce0b22ca-f5a3-4ca0-a06a-d783abefd8f3" = Workspaces{[workspaceId="ce0b22ca-f5a3-4ca0-a06a-d783abefd8f3"]}[Data],
    #"4950f52f-1748-4fd6-92c2-62e8f141c1ab" = #"ce0b22ca-f5a3-4ca0-a06a-d783abefd8f3"{[dataflowId="4950f52f-1748-4fd6-92c2-62e8f141c1ab"]}[Data],
    Invoice_History_ = #"4950f52f-1748-4fd6-92c2-62e8f141c1ab"{[entity="Invoice_History",version=""]}[Data],
    #"Filtered Rows" = Table.SelectRows(Invoice_History_, each Date.IsInPreviousNMonths([DATE], 1))
in
    #"Filtered Rows"



let
    Source = PowerPlatform.Dataflows(null),
    Workspaces = Source{[Id="Workspaces"]}[Data],
    #"ce0b22ca-f5a3-4ca0-a06a-d783abefd8f3" = Workspaces{[workspaceId="ce0b22ca-f5a3-4ca0-a06a-d783abefd8f3"]}[Data],
    #"4950f52f-1748-4fd6-92c2-62e8f141c1ab" = #"ce0b22ca-f5a3-4ca0-a06a-d783abefd8f3"{[dataflowId="4950f52f-1748-4fd6-92c2-62e8f141c1ab"]}[Data],
    Invoice_History1 = #"4950f52f-1748-4fd6-92c2-62e8f141c1ab"{[entity="Invoice_History"]}[Data],
    #"Filtered Rows1" = Table.SelectRows(Invoice_History1, each ([R Dim] <> null)),
    #"Filtered Rows" = Table.SelectRows(#"Filtered Rows1", each [DATE] >= DateTime.From(period[from]) and [DATE] <= DateTime.From(period[to])),
    #"Appended Query" = Table.Combine({#"Invoice History Current Month", #"Filtered Rows"}),
    #"Changed Type" = Table.TransformColumnTypes(#"Appended Query",{{"DATE", type date}})
in
    #"Changed Type"

let
    Source = PowerPlatform.Dataflows(null),
    Workspaces = Source{[Id="Workspaces"]}[Data],
    #"ce0b22ca-f5a3-4ca0-a06a-d783abefd8f3" = Workspaces{[workspaceId="ce0b22ca-f5a3-4ca0-a06a-d783abefd8f3"]}[Data],
    #"4950f52f-1748-4fd6-92c2-62e8f141c1ab" = #"ce0b22ca-f5a3-4ca0-a06a-d783abefd8f3"{[dataflowId="4950f52f-1748-4fd6-92c2-62e8f141c1ab"]}[Data],
    #"Invoice_History R36" = #"4950f52f-1748-4fd6-92c2-62e8f141c1ab"{[entity="Invoice_History R36"]}[Data],
    #"Filtered Rows1" = Table.SelectRows(#"Invoice_History R36", each [PPS Unit Status] <> "D")
in
    #"Filtered Rows1"

    1105991610