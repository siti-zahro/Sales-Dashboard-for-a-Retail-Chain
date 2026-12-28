# 📊Sales Dashboard for a Retail Chain

## The Brief
A personal-care retail chain operates across NCR, Luzon, Visayas, and Mindanao.   
The VP of Sales gets a 40-tab spreadsheet every month and reads none of it.   
You have twelve months of sales by region, province, and category, with targets.   

---
### My Role
I am the BI analyst on the commercial team.   
**Deliverable**: a published, interactive one-page dashboard plus a 5-sentence executive summary.   

### The Task
Create one interactive page that answers, at a glance, how are we doing versus target, where, and in what categories, with the December season clearly visible.   
   
<img width="721" height="881" alt="{A0E7274C-BAB3-4365-89F8-A64343B2ECFF}" src="https://github.com/user-attachments/assets/356654d2-226f-4f44-9ca4-79681c8d3edc" />

## Data Source
Data of monthly sales by region, province, and category from July 2025 to June 2026 are provided and can be downloaded at [Retail Sales File](https://www.millennialbusinessacademy.net/practice-projects/retail-sales-ph.csv), with the name of the file is `retail-sales-ph.csv`, containing 960 rows.   
The columns included are `month`, `region`, `province`, `category`, `units_sold`, `revenue`, `target`.   

Source links: [Millennial Business Academy · Tableau Project · Intermediate](https://www.millennialbusinessacademy.net/free-resources/practice-projects/tableau-regional-sales-dashboard#tasks)
<br><br>
Data visualization: [Tableau](https://public.tableau.com/views/RetailSalesMBADashboard/Dashboard1?:language=en-GB&publish=yes&:sid=&:redirect=auth&:display_count=n&:origin=viz_share_link) [STILL ON PROGRESS]

## Business Task
Work through these in order, the way the engagement would actually run.

1. Create KPI cards: total revenue, total target, and attainment percent.
2. Build a monthly revenue trend line with the target as a reference line; the holiday spike should be obvious.
3. Build a revenue-by-region bar chart sorted descending, with attainment percent as a label or color.
4. Build a category treemap or bar to show the mix, and identify the leading category.
5. Add region and category filters that drive every chart on the page.
6. Assemble a single dashboard with a clear title, one message per chart, and mobile-friendly sizing.
7. Publish to Tableau Public and write a 5-sentence executive summary of what you see.
---
# Data Checking

1. Checking the type of each columns.
   ```sql
   SELECT TYPEOF(month) AS month,
      TYPEOF(region) AS region,
      TYPEOF(province) AS province,
      TYPEOF(category) AS category,
      TYPEOF(units_sold) AS units_sold,
      TYPEOF(revenue) AS revenue,
      TYPEOF(target) AS target
   FROM SQL1.sales
   LIMIT 1;
   ```
   Resulting as below.   
   <img width="604" height="55" alt="{2CABA611-45F9-4F0C-B5E5-C8D507980A85}" src="https://github.com/user-attachments/assets/d39132e6-b355-47d2-bea4-8497c894eb09" />

2. Checking the number of null value in each columns.
   ```sql
   SELECT
     COUNT(*)-COUNT(month) AS month,
     COUNT(*)-COUNT(region) AS region,
     COUNT(*)-COUNT(province) AS province,
     COUNT(*)-COUNT(category) AS category,
     COUNT(*)-COUNT(units_sold) AS units_sold,
     COUNT(*)-COUNT(revenue) AS revenue,
     COUNT(*)-COUNT(target) AS target
   FROM `SQL1.sales`;
   ```
   Resulting 0 for all columns, means there is not a null cell in this data.

3. Checking for duplicate rows.
   ```sql
   SELECT
     COUNT(month)-COUNT(DISTINCT month) AS month,
     COUNT(region)-COUNT(DISTINCT region) AS region,
     COUNT(province)-COUNT(DISTINCT province) AS province,
     COUNT(category)-COUNT(DISTINCT category) AS category,
     COUNT(units_sold)-COUNT(DISTINCT units_sold) AS units_sold,
     COUNT(revenue)-COUNT(DISTINCT revenue) AS revenue,
     COUNT(target)-COUNT(DISTINCT target) AS target
   FROM `SQL1.sales`;
   ```
   Resulting as below.   
   <img width="588" height="58" alt="image" src="https://github.com/user-attachments/assets/30eaad01-d86b-4096-b3be-ed00aaa63ce4" />

---
# Business Task and Output [STILL ON GOING]
Work through these in order, the way the engagement would actually run.

1. Create KPI cards: total revenue, total target, and attainment percent.
   ```sql
   SELECT
     SUM(revenue) AS Total_revenue,
     SUM(target) AS Total_target,
     ROUND((SUM(revenue)/SUM(target))*100,2) AS Percentage
   FROM `SQL1.sales`;
   ```
   <img width="438" height="57" alt="{5BC4B7F5-085E-4376-A551-09D1D63C43CB}" src="https://github.com/user-attachments/assets/57107ae3-15d4-489f-8052-93ec999fcecc" />

3. Build a monthly revenue trend line with the target as a reference line; the holiday spike should be obvious.
4. Build a revenue-by-region bar chart sorted descending, with attainment percent as a label or color.
5. Build a category treemap or bar to show the mix, and identify the leading category.
6. Add region and category filters that drive every chart on the page.
7. Assemble a single dashboard with a clear title, one message per chart, and mobile-friendly sizing.
8. Publish to Tableau Public and write a 5-sentence executive summary of what you see.
