// Return the matching string in first capture group
// Remember to escape '\' as '\\'
( target, regex ) =>
    let
        res =
            try
                Web.Page (
                    "<script>
                        var x = '" & target & "';
                        var y = new RegExp ( '" & regex & "','i' );
                        var b = y.exec ( x );
                        document.write ( b[0] );
                    </script>"
                )[Data]{0}[Children]{0}[Children]{1}[Text]{0}
            otherwise
                null
    in
        if res = "null" then null else res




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