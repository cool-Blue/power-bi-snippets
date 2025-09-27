// Return the matching string and capture groups
( target, regex ) =>
    let
        restxt =
            try
                Web.Page (
                    "<script>
                        var x = '" & target & "';
                        var y = new RegExp ( '" & regex & "','i' );
                        var b = x.match ( y );
                        document.write ( b );
                    </script>"
                )[Data]{0}[Children]{0}[Children]{1}[Text]{0}
            otherwise
                null,
        res =
            if restxt <> "null" then
                let
                    resList = Text.Split ( restxt, "," )
                in
                    [match = resList{0}, captureGroups = List.Range ( resList, 1 ) ]
            else
                null
    in
        res



let
    target = "JB'S",
    regex = "^(?=.*[0-9])(?=.*[A-Z]).{4,}$",
    res = Web.Page (
        "<script>
            var x = '" & target & "';
            var y = new RegExp ( '" & regex & "','i' );
            var b = x.match ( y );
            document.write ( b );
        </script>"
    )[Data]{0}[Children]{0}[Children]{1}[Text]{0}
in
    res
    if res = "null" then null else res