( catalogueNames as list, query as text ) as table =>
    let
        getCurrent = ( catalogue as text ) => DMV_against_catalogue (catalogue, query),
        Source = List.Accumulate (
            catalogueNames, null,
            (state, current) =>
                if state = null then
                    getCurrent (current)
                else
                    Table.Combine ( { state, getCurrent (current) } )
        )
    in
        Source