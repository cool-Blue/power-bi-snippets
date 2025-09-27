// C:\Users\RXS31\Documents\Product Management\Power BI\replaceMulti.1.m
//exports a custom function that accepts a text argument and a list of replacements
// Replaces any occurence, not just whole words
let
    //text as text
    //replList  as list {{old, new} , ...} or table [ [old], [new] ]
    //returns text, with the old values replaced by the new values
    repl = (text as text, replacements  as any) =>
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
                    (oldText, current) => let
                        target = current{0},
                        replText = Text.From ( current{1} )
                    in
                        try
                            Text.Replace (
                                oldText,
                                target,
                                replText
                            )
                        otherwise oldText
                )
in repl