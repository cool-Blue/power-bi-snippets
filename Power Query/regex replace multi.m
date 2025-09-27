    // hard coded for item code patterns
( target ) =>
    let
        restxt =
            try
                Web.Page (
                    "<script>
                        var x = '" & target & "';
                        var alpha = new RegExp ( '[A-Z]', 'ig' );
                        var num = new RegExp ( '[0-9]', 'ig' );
                        var sep = new RegExp ( '\\-', 'ig' );
                        var res = x.replace ( alpha, 'A' ).replace ( num, '0' ).replace ( sep, ' ' );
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