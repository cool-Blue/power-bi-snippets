( _ ) =>
    try
        let
            dd = Date.From ( _ ),
            tt = Date.ToText ( dd, [Format = "yyyyMM"])
        in
            tt
    otherwise
        _

// usage
//  renamedColumns = Table.TransformColumnNames ( #"Changed Type", dateToYYYYMM )
