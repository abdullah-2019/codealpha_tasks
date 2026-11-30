// Example: import a CSV from a local project Data folder.
// In Power BI Desktop: Get Data > Text/CSV > Transform Data.
// Replace the file path with the location on your computer.
let
    Source = Csv.Document(
        File.Contents("C:\\CodeAlpha_PowerBI_Projects\\01_Financial_Health\\Data\\Fact_Transactions.csv"),
        [Delimiter=",", Encoding=65001, QuoteStyle=QuoteStyle.Csv]
    ),
    Headers = Table.PromoteHeaders(Source, [PromoteAllScalars=true]),
    Types = Table.TransformColumnTypes(Headers,{
        {"TransactionID", Int64.Type},
        {"TransactionDate", type date},
        {"AccountID", Int64.Type},
        {"Department", type text},
        {"Region", type text},
        {"Amount", Currency.Type},
        {"Status", type text}
    }),
    CleanText = Table.TransformColumns(Types,{
        {"Department", Text.Trim, type text},
        {"Region", Text.Trim, type text},
        {"Status", Text.Trim, type text}
    }),
    ValidRows = Table.SelectRows(CleanText, each [TransactionID] <> null and [Amount] <> null and [Amount] >= 0)
in
    ValidRows
