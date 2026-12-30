# Retail Business Intelligence

**Sanjay Gummadi · Excel · MySQL 8 · Power Query · Power BI · DAX**

Where does sales growth translate into profit? In this Superstore case study, Furniture generated $754,747.76 in sales but retained just 2.61% as profit. Tables and Bookcases together lost $21,385.28. These two product lines are the first place I would investigate pricing.

[Dashboard PDF](04_PowerBI/Retail_Business_Intelligence.pdf) · [Business findings](Business_Insights.md) · [SQL analysis](03_SQL/business_analysis.sql) · [17 DAX measures](DAX_Measures.md)

## Results across 2023–2026

| Sales | Profit | Margin | Orders | Customers | Units |
|---:|---:|---:|---:|---:|---:|
| $2,326,534.35 | $292,296.81 | 12.56% | 5,111 | 804 | 38,654 |

## Explore the report

![Executive overview](05_Screenshots/Executive_Overview.png)

| Report page | Question to explore |
|---|---|
| Executive Overview | How did revenue and profit change by year? Select 2026 to see $745,567.53 from 1,723 orders. |
| [Sales & Profitability](05_Screenshots/Sales_Profitability.png) | Which subcategories lost money, and how did margins vary by discount? |
| [Customers & Regions](05_Screenshots/Customer_Regional_Analysis.png) | Which high-revenue customers were unprofitable? Compare the West and Central regions. |

## How the analysis works

1. **Excel** — Checked row IDs, dates, numeric types, discount bounds and missing cells. Each of the 10,194 rows describes an order line. Counting distinct order IDs prevents multi-product purchases from inflating order counts.
2. **MySQL** — Imported the cleaned CSV and reconciled totals with Excel. Five queries cover subcategories, discounts, regions, annual growth and customer rankings. CTEs and LAG compare consecutive years.
3. **Power Query** — Built a sales fact table with customer, region, product and date dimensions. The 1,862 product IDs mapped to 1,894 ID–name combinations. Using both fields for Product_Key preserved those differences.
4. **Power BI** — Used single-direction, one-to-many relationships from dimensions to sales. The calendar filters Order Date. The report and SQL analysis use the same cleaned CSV independently.

## Reproduce the analysis

- Obtain Superstore Sales from [Tableau sample data](https://public.tableau.com/app/resources/sample-data). This project uses the 2023–2026 Orders sheet. Other releases may differ.
- Export the 21 original columns in order as a UTF-8 CSV with a header, ISO dates, unformatted numbers and Windows line endings. Preserve postal codes as text.
- Follow [database_setup.sql](03_SQL/database_setup.sql) on an empty MySQL table, then run the analysis queries.
- Open the [Power BI report](04_PowerBI/Retail_Business_Intelligence.pbix) in Desktop. To refresh, update the CSV path in Power Query under Fact_Sales → Source. Clear slicers before comparing totals.

The dataset describes a fictional retailer. All amounts are USD. The analysis uses the recorded Sales and Profit fields without separate returns adjustments.
