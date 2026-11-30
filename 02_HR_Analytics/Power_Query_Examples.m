let
    Source = Csv.Document(
        File.Contents("C:\\CodeAlpha_PowerBI_Projects\\02_HR_Analytics\\Data\\Dim_Employees.csv"),
        [Delimiter=",", Encoding=65001, QuoteStyle=QuoteStyle.Csv]
    ),
    Headers = Table.PromoteHeaders(Source, [PromoteAllScalars=true]),
    Types = Table.TransformColumnTypes(Headers,{
        {"EmployeeID", Int64.Type},
        {"EmployeeName", type text},
        {"Gender", type text},
        {"Age", Int64.Type},
        {"Department", type text},
        {"JobTitle", type text},
        {"Location", type text},
        {"HireDate", type date},
        {"EmploymentStatus", type text},
        {"TerminationDate", type date},
        {"AnnualSalary", Currency.Type},
        {"EducationLevel", type text}
    }),
    CleanText = Table.TransformColumns(Types,{
        {"EmployeeName", Text.Trim, type text},
        {"Department", Text.Trim, type text},
        {"EmploymentStatus", Text.Trim, type text}
    }),
    ValidEmployees = Table.SelectRows(CleanText, each [EmployeeID] <> null and [HireDate] <> null)
in
    ValidEmployees
