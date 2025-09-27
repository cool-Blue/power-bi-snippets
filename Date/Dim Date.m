let
    startDate = #"Invoice_History Date Range"{0}[Date From],
    InvCurrentMaxDate = DateTime.Date ( List.Max ( #"Invoice History Current Month"[To Date] ) ),
    endDate = List.Max ( { #"Invoice_History Date Range"{0}[Date To], InvCurrentMaxDate } ),
    Source = #"CreateDateDimension"(startDate, endDate),    #"Merged Queries" = Table.NestedJoin(Source, {"YYYYMM"}, #"R DIM", {"YYYYMM"}, "R DIM", JoinKind.LeftOuter),
    #"Expanded R DIM" = Table.ExpandTableColumn(#"Merged Queries", "R DIM", {"MMIDX", "KEY", "DIM", "DIMIDX"}, {"RDIM Month Idx", "RDIM KEY", "R Dim", "DIMIDX"})
in
    #"Expanded R DIM"