let
    Source = AnalysisServices.Databases("powerbi://api.powerbi.com/v1.0/myorg/Bullivants", [TypedMeasureColumns=true, Implementation="2.0"]),
    #"branchesR12Ranked dataset" = Source{[Name="branchesR12Ranked dataset"]}[Data],
    Model1 = #"branchesR12Ranked dataset"{[Id="Model"]}[Data],
    Model2 = Model1{[Id="Model"]}[Data],
    #"Added Items" = Cube.Transform(Model2,
        {
            {Cube.AddAndExpandDimensionColumn, "[salesAgents]",
                {
                    "[salesAgents].[Area].[Area]",
                    "[salesAgents].[Branch].[Branch]",
                    "[salesAgents].[Budget Sales].[Budget Sales]",
                    "[salesAgents].[Cost centre].[Cost centre]",
                    "[salesAgents].[Hub].[Hub]",
                    "[salesAgents].[Initials].[Initials]",
                    "[salesAgents].[Name].[Name]",
                    "[salesAgents].[Name Raw].[Name Raw]",
                    "[salesAgents].[Next level authority].[Next level authority]",
                    "[salesAgents].[Primary WHS].[Primary WHS]",
                    "[salesAgents].[Sales].[Sales]",
                    "[salesAgents].[Salesman Y/N].[Salesman Y/N]",
                    "[salesAgents].[Signature].[Signature]"},
                {
                    "Area",
                    "Branch",
                    "Budget Sales",
                    "Cost centre",
                    "Hub",
                    "Initials",
                    "Name",
                    "Name Raw",
                    "Next level authority",
                    "Primary WHS",
                    "Sales",
                    "Salesman Y/N",
                    "Signature"
                }
            }
        })
in
    #"Added Items"