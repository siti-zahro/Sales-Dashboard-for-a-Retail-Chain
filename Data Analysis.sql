-- Data Analysis

-- 1. Create KPI cards: total revenue, total target, and attainment percent.
SELECT
  SUM(revenue) AS Total_revenue,
  SUM(target) AS Total_target,
  ROUND((SUM(revenue)/SUM(target))*100,2) AS Percentage
FROM `SQL1.sales`
  
--2. Build a monthly revenue trend line with the target as a reference line; the holiday spike should be obvious.
--3. Build a revenue-by-region bar chart sorted descending, with attainment percent as a label or color.
--4. Build a category treemap or bar to show the mix, and identify the leading category.
--5. Add region and category filters that drive every chart on the page.
--6. Assemble a single dashboard with a clear title, one message per chart, and mobile-friendly sizing.
--7. Publish to Tableau Public and write a 5-sentence executive summary of what you see.
