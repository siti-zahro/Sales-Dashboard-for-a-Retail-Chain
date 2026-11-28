-- Data Analysis

-- Create KPI cards: total revenue, total target, and attainment percent

SELECT
  SUM(revenue) AS Total_revenue,                           -- resulting 22902916
  SUM(target) AS Total_target,                             -- resulting 23482202
  ROUND((SUM(revenue)/SUM(target))*100,2) AS Percentage    -- resulting 97.53
FROM `SQL1.sales`;
