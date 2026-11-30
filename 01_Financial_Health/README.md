# CodeAlpha Project 1 — Financial Health Dashboard

## Business objective
Create an interactive SME financial dashboard covering profitability, budget performance, balance-sheet position and cash-flow trends.

## Dataset
All records are **synthetic and generated for learning/demo purposes**. Currency is a fictional reporting currency (CU); do not treat it as real company financial information.
- `Dim_Accounts.csv`: chart of accounts and account classifications.
- `Dim_Departments.csv` and `Dim_Regions.csv`: conformed slicer dimensions for transaction and budget analysis.
- `Fact_Transactions.csv`: 2,805+ transaction records across Jan-2024 to Dec-2026.
- `Fact_Budget.csv`: monthly departmental revenue and expense budgets.
- `Fact_BalanceSheet.csv`: month-end account balances.
- `Fact_CashFlow.csv`: monthly operating, investing and financing cash flow.

## Recommended report pages
1. Executive Overview — Revenue, expenses, net profit, net margin, cash, current ratio.
2. Profitability — monthly revenue/expense/profit trends, department and region analysis.
3. Budget vs Actual — revenue and expense variance, departmental performance.
4. Financial Position — assets, liabilities, equity and liquidity ratios.
5. Cash Flow — operating/investing/financing flows and net cash movement.

## Model relationships
- `Dim_Accounts[AccountID]` 1:* `Fact_Transactions[AccountID]`
- `Dim_Accounts[AccountID]` 1:* `Fact_BalanceSheet[AccountID]`
- `Dim_Departments[Department]` 1:* `Fact_Transactions[Department]` and 1:* `Fact_Budget[Department]`
- `Dim_Regions[Region]` 1:* `Fact_Transactions[Region]`
- Create a calendar table and relate its Date to `Fact_Transactions[TransactionDate]`.
- Relate calendar Date to `Fact_Budget[MonthStart]`, `Fact_BalanceSheet[SnapshotDate]` and `Fact_CashFlow[MonthStart]` (one active relationship per fact table).
- Keep dimensions filtering facts in a single direction.

## Important modeling note
For the synthetic transactions, use `Status = "Posted"` for actuals. Revenue and expense amounts are positive in the source; measures classify them using the account dimension. Budget amounts are monthly departmental targets.
