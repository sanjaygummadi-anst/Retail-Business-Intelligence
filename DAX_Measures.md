# Retail BI measure reference

Create each measure separately in Fact_Sales. Mark Dim_Date as the date table and link its Date column to Order Date. Format margins, discounts and growth as percentages, counts as whole numbers and money as USD.

## 1. Total Sales

Sum of Sales across visible lines.

```dax
Total Sales = SUM(Fact_Sales[Sales])
```

## 2. Total Profit

Sum of Profit across visible lines.

```dax
Total Profit = SUM(Fact_Sales[Profit])
```

## 3. Total Quantity

Sum of Quantity across visible lines.

```dax
Total Quantity = SUM(Fact_Sales[Quantity])
```

## 4. Total Orders

Counts each visible Order ID once.

```dax
Total Orders = DISTINCTCOUNT(Fact_Sales[Order ID])
```

## 5. Total Customers

Counts each visible Customer ID once.

```dax
Total Customers = DISTINCTCOUNT(Fact_Sales[Customer ID])
```

## 6. Total Products

Counts each visible Product_Key once.

```dax
Total Products = DISTINCTCOUNT(Fact_Sales[Product_Key])
```

## 7. Profit Margin

Profit per dollar of sales, weighted by sales.

```dax
Profit Margin = DIVIDE([Total Profit], [Total Sales])
```

## 8. Average Order Value

Revenue per distinct order.

```dax
Average Order Value = DIVIDE([Total Sales], [Total Orders])
```

## 9. Revenue Per Customer

Revenue per active customer in the selected period.

```dax
Revenue Per Customer = DIVIDE([Total Sales], [Total Customers])
```

## 10. Average Discount

Each order line receives equal weight.

```dax
Average Discount = AVERAGE(Fact_Sales[Discount])
```

## 11. Previous Year Sales

Shifts the visible date range back one year.

```dax
Previous Year Sales = CALCULATE([Total Sales], SAMEPERIODLASTYEAR(Dim_Date[Date]))
```

## 12. Previous Year Profit

Shifts the visible date range back one year.

```dax
Previous Year Profit = CALCULATE([Total Profit], SAMEPERIODLASTYEAR(Dim_Date[Date]))
```

## 13. Sales Growth YoY

Relative growth for one selected year. Missing or zero prior values return blank.

```dax
Sales Growth YoY = IF(
    HASONEVALUE(Dim_Date[Year]),
    DIVIDE([Total Sales] - [Previous Year Sales], [Previous Year Sales])
)
```

## 14. Profit Growth YoY

Relative growth for one selected year. Missing or zero prior values return blank.

```dax
Profit Growth YoY = IF(
    HASONEVALUE(Dim_Date[Year]),
    DIVIDE([Total Profit] - [Previous Year Profit], [Previous Year Profit])
)
```

## 15. Total Loss

Positive magnitude of losses on negative lines.

```dax
Total Loss = ABS(CALCULATE([Total Profit], Fact_Sales[Profit] < 0))
```

## 16. Loss Making Orders

Counts orders with negative net profit across the lines remaining after filters.

```dax
Loss Making Orders = COUNTROWS(FILTER(VALUES(Fact_Sales[Order ID]), [Total Profit] < 0))
```

## 17. Sales YTD

Sales from January 1 through the latest visible date in that year.

```dax
Sales YTD = TOTALYTD([Total Sales], Dim_Date[Date])
```

