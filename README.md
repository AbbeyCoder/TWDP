# TWDP Data Analysis Coursework

Coursework projects by Abiodun Bambe from the TWDP data analysis programme, covering Excel, SQL, Power BI and Python. Training work, labelled plainly. Not client results.

## Excel: Sales Performance Dashboard

`excel/Sales_Dashboard.xlsx`

49 cleaned orders, January to May 2026, 7 cities, amounts in naira. Five sheets: Dashboard, Insights & Actions, Summary, Clean_Data and Cleaning Log. Eight charts, KPI formulas, summary tables and a what-if calculator.

Headline numbers, read from the workbook itself:

- Total revenue ₦43.25M, total profit ₦9.37M, profit margin 21.7%
- Average order value ₦882,692, average discount 6.9%, average days to ship 4.7
- Laptops are 27% of revenue at a 10.9% margin. Accessories are 21% of revenue and 36% of profit.
- Margin falls from 35.3% with no discount to 10.8% at 11 to 15% discount.
- Kano orders take about 16 days to ship against about 3 in Lagos.

Limits stated in the workbook: small samples per city and salesperson, one missing order ID, and three ship dates before their order dates. Splits are pointers, not proof.

## SQL: hospital patients and doctors

`sql/LMS_Project.sql`, with query screenshots in `screenshots/`

T-SQL coursework over Patients and Doctors tables: filters, DISTINCT, COUNT and AVG, GROUP BY with HAVING, CASE age and stay bands, date parts with YEAR and DATENAME, and joins for doctor workload.

This is a corrected copy. Corrections made before publishing, original kept private:

- Average stay above 4 days now filters with HAVING AVG, not WHERE.
- Doctor with the highest patient count now orders by the count descending and counts patients, not joined rows.
- Middle-aged band is 40 to 59 inclusive. Age 59 no longer falls into Senior.
- Admission date uses an ISO date literal, and two missing statement endings were added.

## Power BI: Student Enrollment and Performance Dashboard

`power-bi/Student_Performance_Dashboard.pdf`

22 students, 39 enrollments, average score 79.08. Enrollments and average score by course, students by programme.

## Python: pandas, Matplotlib, Seaborn

`python/orders_analysis.py` with `python/orders_public.csv` and charts.

150 orders, January to December 2024. Recorded revenue ₦11,659,060.
Kano highest region revenue at ₦3,207,360. Furniture is about 79% of
revenue. Only 52 orders delivered, 47 cancelled, so recorded revenue
includes cancelled orders and is labelled that way. Emails removed and
customer names anonymised in the public data copy. Script reruns with
pandas, Matplotlib and Seaborn.

## What this proves

Excel cleaning, formulas, dashboards and insight writing. SQL querying, grouping and joins. Power BI dashboard building. Python data handling and charts with pandas, Matplotlib and Seaborn.
