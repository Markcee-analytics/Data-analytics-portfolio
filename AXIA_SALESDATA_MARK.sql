CREATE DATABASE AXIA_SALESDATA;
CREATE TABLE sales_data(
Order_ID VARCHAR (50),
 YEAR INT, 
 Order_Date DATE, 
 Month VARCHAR (50), 
 Ship_Mode VARCHAR (50),
Customer_ID VARCHAR (50), 
Customer_Name VARCHAR(50), 
Segment  VARCHAR(50),
City  VARCHAR(50), 
State  VARCHAR(50), 
Postal_Code INT, 
Region  VARCHAR(50),
Product_ID  VARCHAR(50), 
Category  VARCHAR(50), 
Sub_Category  VARCHAR(50),
Sales FLOAT(20), 
Quantity INT, 
Profit DECIMAL(10,2)
);

SELECT * FROM sales_data LIMIT 10;
   SELECT 
    SUM(Sales) AS Total_Revenue,
    SUM(Profit) AS Total_Profit
FROM sales_data;

SELECT Region, 
 SUM(Sales)
 AS Total_sales
FROM sales_data

GROUP BY Region
ORDER BY 2 DESC;


SELECT Category,
SUM(Sales) AS Total_Sales,
SUM(Profit) AS Total_Profit
FROM Sales_data
GROUP BY Category
ORDER BY 2 DESC;

SELECT Segment,
AVG(Sales) AS Avg_Sales_Per_Order
FROM sales_data
GROUP BY Segment;

SELECT Order_ID, Sales
FROM sales_data
HAVING Sales > 1000
ORDER BY 2 DESC;

SELECT Sub_Category, 
SUM(Profit) AS Total_Profit
FROM sales_data
GROUP BY Sub_Category
ORDER BY 2 DESC LIMIT 5;

SELECT Category,
SUM(Profit) AS Total_Profit
FROM Sales_data
GROUP BY Category
HAVING Total_Profit > 10000;
