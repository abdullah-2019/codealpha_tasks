# Build guide — Financial Health
1. Open Power BI Desktop → Get data → Text/CSV; load all five CSVs in `Data`.
2. Set types: date columns as Date, IDs as Whole Number, amounts/balances as Decimal or Fixed Decimal.
3. Create the relationships documented in README. Build `Dim_Date` from the DAX expression in `DAX_Measures.dax` and mark it as the date table.
4. Add the measures from `DAX_Measures.dax`.
5. Add slicers for Date, Department and Region. Use synced slicers where helpful.
6. Build pages from README. Use a consistent restrained palette, clear titles, currency units and explanatory tooltips.
7. Validate totals against filtered source CSVs before publishing.
