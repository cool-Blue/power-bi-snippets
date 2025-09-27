// C:\Users\RXS31\Documents\Product Management\Power BI\replaceMulti.1.m
//exports a custom function that accepts a text argument and a list of replacements
// replaces whole word (space seperated) only, from replacementsWord
// replaces by character from replacements
let
    //text as text
    //replacementsWord  as list {{old, new} , ...} or table [ [old], [new] ]
    //replacements  as list {{old, new} , ...} or table [ [old], [new] ]
    //returns text, with the old values replaced by the new values
    repl = (text as text, replacementsWord as any, optional replacements as any) =>
        let
            replAll = (text as text, replacements  as any) =>
                if text = "" or text = null then
                    text
                else
                    let
                        replList = 
                            if Value.Is(replacements, type table) then 
                                Table.ToList(replacements, each _)
                            else
                                replacements
                    in
                        List.Accumulate(replList, text,
                            (state, current) => try Text.Replace(state, current{0}, current{1}) otherwise state
                        )
        in
            if text = "" or text = null then
                text
            else
                let
                    combined = try
                        let
                            replList = 
                                if Value.Is(replacementsWord, type table) then 
                                    Table.ToList(replacementsWord, each _)
                                else
                                    replacementsWord,
                            TurnLinesToList = Text.Split(text, "#(lf)"),
                            ReplTextList = List.Transform(TurnLinesToList,
                                each let
                                    TurnTextToList = Text.Split(_, " ")
                                in
                                    Text.Combine(
                                        List.ReplaceMatchingItems(TurnTextToList, replList),
                                        " "
                                    )
                            )
                            in
                                Text.Combine(ReplTextList, "#(lf)")
                        otherwise text

                in
                    if not (replacements = null) then
                        replAll(combined, replacements)
                    else
                         combined
in repl