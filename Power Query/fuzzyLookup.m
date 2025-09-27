//exports a custom function that accepts a text argument a table to lookup, a match column name and a return column name
let
    //text as text
    //lookupTable as table
    //lookup column name as text
    //value column name as text
    //returns a list with the value member of the best matching record and the score
/**/fuzzyLookup = (text as text, lookupTable  as table, lookupCol as text, valueCol as text) =>

        let
/**/
/*
    text = "NT",
    lookupTable = LEKCubeGroupedByABN,
    lookupCol = "Cleaned Names",
    valueCol = "Cleaned Names",
*/
//          hardwire the minimum similarity
            minMatch = 1,

//          convert to upper case
//          convert the search terms to a list and use List.Intersect and List.Count to register hits
//          exclude single letter terms
            TextAsList0 = Text.Split(text, " "),
            TextAsList = List.Select(TextAsList0, each Text.Length(_) > 1),
            TextAsListUpper = List.Transform(TextAsList, Text.Upper),
            len = List.Count(TextAsList),
            _minMatch = if len < minMatch then len else minMatch,
            RenameLookupCol = Table.RenameColumns(lookupTable,{{lookupCol, "Lookup"}}),

//          for debugging, add the number of hits in a new column
//            scoresCol = Table.AddColumn(RenameLookupCol, "Score", each ""),
/*          scoresCol = Table.AddColumn(RenameLookupCol, "Score",
                each 
                    List.Count(List.Intersect({Text.Split([Lookup], " "), TextAsListUpper}))
            ),
*/
//          Populate Scores
            scored = Table.AddColumn(RenameLookupCol, "Score",
                each let
                    LookupUpper = Text.Upper([Lookup]),
                    LookupUpperList = Text.Split(LookupUpper, " ")
                in
                    List.Count(List.Intersect({LookupUpperList, TextAsListUpper})),
                type number
            ),
//          select all rows that have the minimum hits and sort the results
            matched = Table.SelectRows(scored, each [Score] >= _minMatch),
                
//          If there are qualified rows, extract the value as text
            retValue = if not Table.IsEmpty(matched) then
                let
//                  allow for lookup and value columns being the same
                    RestoreLookupCol = Table.RenameColumns(matched,{{"Lookup", lookupCol}}),
                    sortedMatches = Table.Sort(RestoreLookupCol, {{"Score", Order.Descending}}),
                    ret = Record.SelectFields(sortedMatches{0}, {valueCol, "Score"})
//                    retValue  = Record.Field(ret, valueCol)
//              in retValue
                in ret
            else
                "#N/A"                
        in
            retValue 
 in fuzzyLookup