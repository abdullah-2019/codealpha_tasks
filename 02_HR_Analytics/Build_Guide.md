# Build guide — HR Analytics
1. Load the four CSV files from `Data`.
2. Apply date, whole-number, decimal and currency data types.
3. Create relationships as listed in README. Keep recruitment separate from employee-level facts.
4. Create `Dim_Date`, mark it as the date table, and relate to relevant date columns. Use inactive date relationships where needed.
5. Add measures from `DAX_Measures.dax`. For true period attrition, build a monthly employee snapshot; the provided simple measure is a demo-level count ratio, not a rigorous monthly cohort attrition rate.
6. Add slicers for Department, Location, Gender and ReviewYear.
7. Build the five report pages and include a note defining each metric.
8. Validate active headcount and terminated headcount against the employee dimension.
