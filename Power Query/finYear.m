(d as date) =>
    let
        y = Date.Year(d),
        m = Date.Month(d)
    in
        if m < 7 then
            y
        else
            y + 1