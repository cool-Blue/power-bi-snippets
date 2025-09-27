let
    yyyymmdd = (yearOrDate as any, optional month as number, optional day as number) =>
        let
            Source = 
                if month = null then
                    @yyyymmdd ( Date.Year(yearOrDate), Date.Month(yearOrDate), Date.Day(yearOrDate))
                else
                    let
                        year = yearOrDate
                    in
                        if day = null then
                            year * 100 + month 
                        else 
                            year * 10000 + month * 100 + day
        in
            Source
in
    yyyymmdd