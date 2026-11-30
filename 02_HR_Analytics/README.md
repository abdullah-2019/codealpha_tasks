# CodeAlpha Project 2 — Human Resources Analytics

## Business objective
Help HR leaders understand workforce composition, recruitment efficiency, employee turnover, performance and satisfaction.

## Dataset
All employee and applicant records are synthetic. Names are fictional labels; no real employee information is included.
- `Dim_Employees.csv`: 650 employees, employment status, role, department, location and salary.
- `Fact_Performance.csv`: annual performance, goal achievement and satisfaction scores.
- `Fact_Recruitment.csv`: 500 applicant records with recruitment stage, time-to-hire and recruitment cost.
- `Fact_Absence.csv`: 1,400 absence records with dates, types and days absent.

## Recommended report pages
1. Workforce Overview — headcount, active employees, average salary, gender and department mix.
2. Attrition — leavers, attrition rate, tenure, department and location patterns.
3. Recruitment — applications, hired candidates, conversion, average time-to-hire and cost.
4. Performance & Engagement — ratings, goal achievement and satisfaction.
5. Attendance — absence days, absence types and monthly trends.

## Model relationships
- `Dim_Employees[EmployeeID]` 1:* `Fact_Performance[EmployeeID]`
- `Dim_Employees[EmployeeID]` 1:* `Fact_Absence[EmployeeID]`
- Use separate date dimensions for HireDate/TerminationDate if analyzing multiple date roles, or inactive relationships with USERELATIONSHIP.
- Recruitment is an applicant pipeline fact and should be analyzed by ApplicationDate; do not join applicants to employees unless a reliable candidate-to-employee key is introduced.
