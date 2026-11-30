# Build guide — Real Estate Market Trends
1. Load the four CSV files in `Data`.
2. Apply date, whole number, decimal and currency types.
3. Create relationships as described in README. Avoid many-to-many relationships.
4. Add and mark a date table; connect it to listing, sale and market month dates.
5. Add measures from `DAX_Measures.dax`.
6. For map visuals, use Latitude and Longitude fields from properties; set data categories to Latitude and Longitude. Use city/province slicers.
7. Use scatter plots for price vs area, line charts for monthly price index, clustered bars for city comparison, and cards for KPIs.
8. Clearly label the dataset as synthetic and the currency as fictional CU.
