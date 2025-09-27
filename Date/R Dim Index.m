let
    Query1 = #table(
    { "Index", "R Dim"},
    {
        {  10,"MTD"},
        {  9,"R12"},
        {  8,"R13-24"},
        {  7,"R25-36"},
        {  6,"R37-48"},
        {  5,"R49-60"},
        {  4,"R61-72"},
        {  3,"R73-84"},
        {  2,"R85-96"},
        {  1,"R97-108"},
        {  0,"R109-120"}
    }
),
    #"Changed Type" = Table.TransformColumnTypes(Query1,{{"R Dim", type text}, {"Index", Int64.Type}})
in
    #"Changed Type"