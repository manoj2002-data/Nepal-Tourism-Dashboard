-- Nepal Tourism Dashboard SQL
SELECT Year, SUM(Arrivals) AS Total_Arrivals, SUM(Revenue_USD) AS Revenue
FROM nepal_tourism GROUP BY Year ORDER BY Year;

SELECT Region, SUM(Arrivals) AS Arrivals,
ROUND(100.0*SUM(Arrivals)/SUM(SUM(Arrivals)) OVER(),1) AS Share_Pct
FROM nepal_tourism WHERE Year=2025 GROUP BY Region ORDER BY Arrivals DESC;

SELECT Month, AVG(Arrivals) AS Avg_Arrivals FROM nepal_tourism
WHERE Year>=2023 GROUP BY Month ORDER BY Month; -- seasonality
