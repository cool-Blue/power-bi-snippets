( target as string, regex as text, replacement as text ) as text =>
    let
        restxt =
            try
                Web.Page (
                    "<script>
                        var x = '" & target & "';
                        var rexp = new RegExp ( '" & regex & "', 'ig' );
                        var res = x.replace ( rexp, '" & replacement & "' );
                        document.write ( res );
                    </script>"
                )[Data]{0}[Children]{0}[Children]{1}[Text]{0}
            otherwise
                null,
        res =
            if restxt <> "null" then
                restxt
            else
                null
    in
        res