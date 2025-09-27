( catalogue as text, dmvQuery as text ) as table  =>
    let
        ds = AnalysisServices.Database(
            "powerbi://api.powerbi.com/v1.0/myorg/Bullivants",
            catalogue,
            [Query=dmvQuery]
        ),
        named_ds = Table.AddColumn ( ds, "catalogue", each catalogue, type text )
    in
        named_ds