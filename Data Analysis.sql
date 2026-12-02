-- Data Analysis

-- Create KPI cards: total revenue, total target, attainment percent, and top region with highest revenue

SELECT *
FROM(
  SELECT region,
  SUM(revenue) AS Total_revenue,                           -- resulting 22902916
  SUM(target) AS Total_target,                             -- resulting 23482202
  ROUND((SUM(revenue)/SUM(target))*100,2) AS Attainment    -- resulting 97.53
  FROM `SQL1.sales`
  GROUP BY region)
ORDER BY Total_revenue DESC
LIMIT 1;
