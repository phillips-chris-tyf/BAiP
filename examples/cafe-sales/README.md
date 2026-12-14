# Exploring café sales using SQL

## Motivation

I wanted to understand how customer purchasing patterns varied across the week and whether this information could inform stock and staffing decisions.

## Data and analytical approach

This is a worked portfolio example using **fictional data** created for teaching. The two CSV files represent sales recorded from Thursday to Saturday in two different weeks. Each row represents one transaction involving one product. Values are in pounds sterling.

I imported the two files into SQLite, checked their structure and record counts, and appended the records using `UNION ALL`. I retained the source of each record and checked for duplicate sale identifiers.

## Skills demonstrated

- Creating and populating a relational database.
- Checking and combining compatible data from different files.
- Filtering, grouping and aggregating records using SQL.
- Validating query results and considering their limitations.

## Example query

```sql
SELECT day_of_week,
       COUNT(*) AS transactions,
       ROUND(SUM(sale_value), 2) AS revenue
FROM sales
GROUP BY day_of_week
ORDER BY revenue DESC;
```

## Findings

| Day | Transactions | Revenue (£) |
|---|---:|---:|
| Saturday | 9 | 38.00 |
| Friday | 5 | 19.00 |
| Thursday | 4 | 15.00 |

Saturday generated the highest revenue in these data. A further query showed that sandwiches accounted for £20 of Saturday's £38 revenue. This might inform stock planning, although I would want to investigate a much longer period before making recommendations.

## Reflection and further work

I checked that the combined table contained 18 records, corresponding to the nine records in each source file. All 18 sale identifiers were distinct. This helped me check that the append had worked as intended, although it does not establish that every transaction was recorded correctly.

The data only cover three days of the week over two weeks. Revenue alone does not establish profitability. I would like to incorporate staffing and stock cost data and investigate a longer period before recommending changes.

## Files and reproducibility

- [Week 1 source data](week_1.csv)
- [Week 2 source data](week_2.csv)
- [Commented SQL analysis](sales_analysis.sql)
- [Completed SQLite database](cafe_sales.db)
- [Selected query results](selected_results.csv)

To reproduce the analysis, create a new database in DB Browser for SQLite. Import the two CSV files as `week_1` and `week_2`, using the first row as column names. Select **Write Changes**. Open the SQL file in the Execute SQL tab, highlight and execute one block at a time, inspect the results and save the changes. Alternatively, download and open the completed database to explore the existing tables.

---

This is an illustrative portfolio entry developed for BAiP with AI assistance. It is not a template to copy verbatim: use your own data, questions, SQL, findings and reflections to demonstrate your own analytical capabilities.
