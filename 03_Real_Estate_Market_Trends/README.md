# CodeAlpha Project 3 — Real Estate Market Trends

## Business objective
Analyze residential and commercial property listings, achieved sale prices, rental yield, market demand/supply and geographic hotspots.

## Dataset
All property, listing, sale and market indicator data are synthetic demonstration data. Currency is fictional CU and coordinates are approximate city-level points with small randomized offsets; they are not verified property addresses.
- `Dim_Properties.csv`: 1,800 property listings across eight Afghan cities.
- `Dim_Locations.csv`: city/province geographic reference and coordinates.
- `Dim_PropertyTypes.csv`: conformed property-type dimension for listing and market trend analysis.
- `Fact_Market_Trends.csv`: monthly city/property-type market indicators from Jan-2024 to Dec-2026.
- `Fact_Sales.csv`: 1,000 synthetic closed-sale records.

## Recommended report pages
1. Market Overview — active listings, average listing price, average sale price, rental yield and demand/supply.
2. Price Analysis — price per square meter by city, property type and month.
3. Rental Investment — monthly rent, annualized gross yield and city/property comparisons.
4. Geographic Hotspots — map using property latitude/longitude, bubble size by listing price or count.
5. Demand & Supply — trend comparison, demand-supply gap and local inflation context.

## Model relationships
- `Dim_Properties[PropertyID]` 1:* `Fact_Sales[PropertyID]`
- `Dim_Locations[City]` 1:* `Dim_Properties[City]`
- `Dim_Locations[City]` 1:* `Fact_Market_Trends[City]`
- `Dim_PropertyTypes[PropertyType]` 1:* `Dim_Properties[PropertyType]` and 1:* `Fact_Market_Trends[PropertyType]`
- Create a date table and relate to listing, sale and monthly market dates.
- Use `Dim_Properties` as the property dimension and keep fact tables at their natural grain.

## Metric definitions
- Gross annual rental yield = monthly rent × 12 ÷ listing price.
- Demand/supply gap = DemandIndex − SupplyIndex.
- Average price per sqm is sourced from the synthetic monthly market index; it is not the same as average property listing price divided by area.
