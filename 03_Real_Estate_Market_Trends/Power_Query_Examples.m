let
    Source = Csv.Document(
        File.Contents("C:\\CodeAlpha_PowerBI_Projects\\03_Real_Estate_Market_Trends\\Data\\Dim_Properties.csv"),
        [Delimiter=",", Encoding=65001, QuoteStyle=QuoteStyle.Csv]
    ),
    Headers = Table.PromoteHeaders(Source, [PromoteAllScalars=true]),
    Types = Table.TransformColumnTypes(Headers,{
        {"PropertyID", Int64.Type},
        {"PropertyType", type text},
        {"City", type text},
        {"Province", type text},
        {"District", type text},
        {"Bedrooms", Int64.Type},
        {"AreaSqM", Int64.Type},
        {"ListingPrice", Currency.Type},
        {"MonthlyRent", Currency.Type},
        {"ListingDate", type date},
        {"ListingStatus", type text},
        {"Latitude", type number},
        {"Longitude", type number}
    }),
    CleanText = Table.TransformColumns(Types,{
        {"City", Text.Trim, type text},
        {"Province", Text.Trim, type text},
        {"District", Text.Trim, type text},
        {"PropertyType", Text.Trim, type text}
    }),
    ValidProperties = Table.SelectRows(CleanText, each [PropertyID] <> null and [AreaSqM] > 0 and [ListingPrice] > 0)
in
    ValidProperties
