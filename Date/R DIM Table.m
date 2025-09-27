let
    N = List.Max(#"R Dim Index"[Index]) + 1, //Index counts from 0, so + 1
    M = N * 12,
    _now = DateTime.Date ( DateTime.LocalNow () ),
    // d0 = Date.EndOfMonth ( _now ),
   d0 = Date.EndOfMonth ( Date.AddMonths ( _now, -1 ) ),
    y0 = Date.Year ( d0 ),
    m0 = Date.Month ( d0 ),
    rdimList = #"R Dim Index"[R Dim],
    // rdimList = { "R12", "R13-24", "R25-36", "R37-48", "R49-60", "R61-72", "R73-84", "R85-96" },
    seed = [
        IDX = 12,
        DATEFROM = Date.StartOfMonth ( d0 ),
        DATETO = d0,
        FY = if m0 < 7 then y0 else y0 + 1,
        YYYY = y0,
        MM = m0,
        MMIDX = 1,
        YYYYMM = y0 * 100 + m0,
        KEY = 0,
        DIM = rdimList{KEY},
        DIMIDX = N - 1
    ],
    FYSET = List.Generate (
        () => seed,
        each [IDX] < M+1,
        each [
            IDX =   [IDX] + 1,
            DATEFROM = Date.StartOfMonth ( Date.AddMonths ( [DATETO], -1 ) ),
            DATETO = Date.EndOfMonth ( DATEFROM ),
            FY =    if [MM] = 7 then [FY] - 1 else [FY],
            YYYY =  if [MM] = 1 then [YYYY] - 1 else [YYYY],
            MM =    if [MM] = 1 then 12 else [MM] - 1,
            MMIDX = 12 - Number.Mod ( [IDX], 12 ),
            YYYYMM = YYYY * 100 + MM,
            KEY = Number.IntegerDivide ( [IDX], 12 ),
            DIM = rdimList{KEY},
            DIMIDX = N - 1 - KEY
        ]
    ),
    #"Converted to Table" = Table.FromList(FYSET, Splitter.SplitByNothing(), null, null, ExtraValues.Error),
    #"Expanded Column1" = Table.ExpandRecordColumn(#"Converted to Table", "Column1",
        {"IDX", "DATEFROM", "DATETO", "FY", "YYYY", "MM", "MMIDX", "YYYYMM", "KEY", "DIM", "DIMIDX"},
        {"IDX", "DATEFROM", "DATETO", "FY", "YYYY", "MM", "MMIDX", "YYYYMM", "KEY", "DIM", "DIMIDX"}
    ),
    #"Changed Type" = Table.TransformColumnTypes(#"Expanded Column1",
        {
            {"IDX", Int64.Type},
            {"DATEFROM", type date},
            {"DATETO", type date},
            {"FY", Int64.Type},
            {"YYYY", Int64.Type},
            {"MM", Int64.Type},
            {"YYYYMM", Int64.Type},
            {"KEY", Int64.Type},
            {"DIM", type text},
            {"MMIDX", Int64.Type},
            {"DIMIDX", Int64.Type}
        }
    ),
    #"Sorted Rows" = Table.Sort(#"Changed Type",{{"YYYYMM", Order.Ascending}})
in
    #"Sorted Rows"