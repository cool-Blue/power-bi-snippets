( theList, theField as text, optional sep as text ) =>
    if theList <> null and Value.Is ( theList, type list ) then
        let
            _sep = if sep = null then ", " else sep,
            drList = List.Transform ( theList,
                each let
                    theRecord = _
                in
                    if Record.HasFields ( theRecord, theField ) then
                        Record.Field ( _, theField )
                    else
                        null
            ),
            drText = Text.Combine ( drList, _sep)
        in
            drText
    else
        null