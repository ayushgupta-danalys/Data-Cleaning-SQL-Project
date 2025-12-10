#  Data Cleaning using SQL Workbench

## Summary
This project demonstrates how raw messy data was cleaned using SQL operations.

---

## Problems in Raw Data
The original dataset had:
- Missing age values
- Wrong date format (YYYY/MM/DD instead of YYYY-MM-DD)
- Duplicate entries
- Inconsistent country formatting
- Blank emails

---

## SQL Operations Performed

### 1. Removed duplicate rows
Logic:
Duplicates were detected based on (CustomerName, Product, PurchaseDate)
Kept only the latest entry.

Example query:
DELETE FROM table ...

### 2. Fixed missing values
- Filled missing Age manually or with logical value
- Filled null emails as 'Unknown'

### 3. Standardized formats
- Country names updated to title case
- Incorrect purchase dates converted using STR_TO_DATE

### 4. Exported final cleaned data from Workbench

---

## Files Included
| File | Description |
|-------|-------------|
| messy.csv | Original dataset |
| cleaned.csv | Cleaned and formatted dataset |
| queries.sql | All SQL queries used step-by-step |
| README.md | Documentation |

---

## Insights 
Example queries:

-- Country having highest total amount value
select Country, sum(Amount) as highest
from customers
group by Country
order by highest desc
limit 1;

## Tools Used
- MYSQL Workbench
- SQL

## Outcome
Final dataset is 
-clean
-Without duplicates
-Correct date format
-logical value filled
-ready for analysis 