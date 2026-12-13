USE sales_analysis;

SELECT COUNT(*) FROM raw_sales_data;

SELECT * FROM raw_sales_data LIMIT 10;
SELECT
    SUM(Sales) AS Total_Sales,
    SUM(Profit) AS Total_Profit
FROM raw_sales_data;
SELECT
    Category,
    SUM(Sales) AS Total_Sales
FROM raw_sales_data
GROUP BY Category
ORDER BY Total_Sales DESC;
SELECT
    Region,
    SUM(Profit) AS Total_Profit
FROM raw_sales_data
GROUP BY Region
ORDER BY Total_Profit DESC;
SELECT
    `Product Name`,
    SUM(Sales) AS Total_Sales
FROM raw_sales_data
GROUP BY `Product Name`
ORDER BY Total_Sales DESC
LIMIT 10;
SELECT
    DATE_FORMAT(STR_TO_DATE(`Order Date`, '%m/%d/%Y'), '%Y-%m') AS Month,
    SUM(Sales) AS Monthly_Sales
FROM raw_sales_data
GROUP BY Month
ORDER BY Month;
SELECT
    Segment,
    SUM(Sales) AS Total_Sales,
    SUM(Profit) AS Total_Profit,
    SUM(Quantity) AS Total_Quantity
FROM raw_sales_data
GROUP BY Segment
ORDER BY Total_Sales DESC;
SELECT
    `Customer Name`,
    SUM(Sales) AS Total_Sales
FROM raw_sales_data
GROUP BY `Customer Name`
ORDER BY Total_Sales DESC
LIMIT 10;
SELECT
    `Ship Mode`,
    SUM(Sales) AS Total_Sales
FROM raw_sales_data
GROUP BY `Ship Mode`
ORDER BY Total_Sales DESC;
SELECT
    Category,
    `Sub-Category`,
    SUM(Sales) AS Total_Sales,
    SUM(Profit) AS Total_Profit
FROM raw_sales_data
GROUP BY Category, `Sub-Category`
ORDER BY Total_Sales DESC;
SELECT
    COUNT(*) AS Total_Records,
    SUM(Sales) AS Total_Sales,
    SUM(Profit) AS Total_Profit,
    SUM(Quantity) AS Total_Quantity,
    AVG(Discount) AS Average_Discount
FROM raw_sales_data;