# international-online-sales-dashboard

Title: 	        International sales analysis of a real UK online retailer (public UCI dataset) in Excel, Power Query, SQL and Tableau.


Data:	        Online Retail, UCI Machine Learning Repository (Chen, 2015), CC BY 4.0. 541,909 real, anonymised transactions, 2010–2011.


What I did:	Imported the file with Power Query; kept the 46,431 non-UK rows; removed 90 duplicates; cleaned product names; labelled cancellations, fees and free items; added regions with a merge; built KPI tables with a two-step Group By; 
                built a PivotTable dashboard with slicers.
                Rebuilt the KPIs with 12 SQL queries in DB Browser for SQLite, and built an interactive Tableau dashboard with a map, monthly trend, and top 10 countries.


How I checked:	The sales total agrees by 4 methods. Orders agree by Power Query and by formula. 37 countries were compared one by one. A refresh test changed the data, and every check still passed.
                SQL and Tableau totals match Excel (SQL_Tableau_Checks: ALL OK).


What I found:	International sales were GBP 1,522,775.65 from 1,872 orders by 418 identified customers in 37 countries (average order GBP 813.45). The EU bought 78.3% of sales, and the top 10 countries made 85.5%.
                Sales depend on very few customers: one Netherlands customer bought 18.3% of all international sales, and the top 10 customers made 50.9%.
                Sales peaked in autumn: September to November 2011 made 33.8% of the year. Cancellations were 5.4% of sales, highest in Spain (12.2%).

Recommendation: Treat the largest accounts as key accounts and reduce the risk by growing markets such as Germany and France, where sales are spread across many customers.


Tools:	        Excel 2021 for Mac: Power Query (filter, Remove Duplicates, text cleaning, custom columns, Merge, Group By), PivotTables, slicers, PivotChart, SUMIFS, XLOOKUP, UNIQUE, FILTER, GETPIVOTDATA.
                SQL (DB Browser for SQLite): SELECT, WHERE, GROUP BY, COUNT(DISTINCT), HAVING, subquery. 
                Tableau Desktop Public Edition: calculated fields, map, Top N with context filter, interactive dashboard.


Limits: 	Historical data; cancellations shown separately; no product categories; a practice project on public data, not client work.


Files:         Excel workbook, one-page PDF dashboard, SQL query file, Tableau workbook (.twbx).
