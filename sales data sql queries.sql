CREATE DATABASE salesmarket;
USE salesmarket;

CREATE TABLE sales_data (
    Order_ID INT,
    Order_Date DATE,
    Customer_Name VARCHAR(50),
    Region VARCHAR(20),
    City VARCHAR(30),
    Category VARCHAR(30),
    Product VARCHAR(50),
    Quantity INT,
    Sales DECIMAL(10,2),
    Profit DECIMAL(10,2),
    Discount DECIMAL(4,2),
    Payment_Mode VARCHAR(20)
);


SHOW VARIABLES LIKE 'secure_file_priv';


LOAD DATA INFILE 'C:/ProgramData/MySQL/MySQL Server 8.0/Uploads/sales_data.csv'
INTO TABLE sales_data
FIELDS TERMINATED BY ','
ENCLOSED BY '"'
LINES TERMINATED BY '\r\n'
IGNORE 1 ROWS
(@Order_ID, @Order_Date, @Customer_Name, @Region, @City, @Category, @Product, @Quantity, @Sales, @Profit, @Discount, @Payment_Mode)
SET
Order_ID = NULLIF(@Order_ID,''),
Order_Date = STR_TO_DATE(NULLIF(@Order_Date,''), '%d-%m-%Y'),
Customer_Name = @Customer_Name,
Region = @Region,
City = @City,
Category = @Category,
Product = @Product,
Quantity = NULLIF(@Quantity,''),
Sales = NULLIF(@Sales,''),
Profit = NULLIF(@Profit,''),
Discount = NULLIF(@Discount,''),
Payment_Mode = @Payment_Mode;

SELECT * FROM sales_data;
SELECT COUNT(*) FROM sales_data;

-- TOTAL SALES
SELECT SUM(Sales) AS Total_Sales FROM sales_data;

-- TOTAL PROFIT
SELECT SUM(Profit) AS Total_Profit FROM sales_data;

-- TOTAL ORDERS
SELECT COUNT(Order_ID) AS Total_Orders FROM sales_data;

-- TOTAL QTY SOLD
SELECT SUM(Quantity) AS Total_Quantity FROM sales_data;

-- AVG ORDER VALUE
SELECT SUM(Sales)/COUNT(Order_ID) AS Avg_Order_Value FROM sales_data;

-- PROFIT MARGIN
SELECT (SUM(Profit)/SUM(Sales))*100 AS Profit_Margin FROM sales_data;

-- SALES BY REGION
SELECT Region, SUM(Sales) AS Total_Sales
FROM sales_data
GROUP BY Region
ORDER BY Total_Sales DESC;

-- SALES BY CATEGORY
SELECT Category, SUM(Sales) AS Total_Sales
FROM sales_data
GROUP BY Category
ORDER BY Total_Sales DESC;

-- SALES BY PRODUCT
SELECT Product, SUM(Sales) AS Total_Sales
FROM sales_data
GROUP BY Product
ORDER BY Total_Sales DESC;

-- SALES BY CITY
SELECT City, SUM(Sales) AS Total_Sales
FROM sales_data
GROUP BY City
ORDER BY Total_Sales DESC;

-- PROFIT BY REGION
SELECT Region, SUM(Profit) AS Total_Profit
FROM sales_data
GROUP BY Region
ORDER BY Total_Profit DESC;


-- PROFIT BY CATEGORY
SELECT Category, SUM(Profit) AS Total_Profit
FROM sales_data
GROUP BY Category
ORDER BY Total_Profit DESC;


-- PROFIT BY PRODUCT
SELECT Product, SUM(Profit) AS Total_Profit
FROM sales_data
GROUP BY Product
ORDER BY Total_Profit DESC;

-- TOP 10 CUSTOMERS
SELECT Customer_Name, SUM(Sales) AS Total_Spent
FROM sales_data
GROUP BY Customer_Name
ORDER BY Total_Spent DESC
LIMIT 10;

-- ORDERS PER CUSTOMER
SELECT Customer_Name, COUNT(Order_ID) AS Order_Count
FROM sales_data
GROUP BY Customer_Name
ORDER BY Order_Count DESC;

-- CUSTOMER WISE PROFIT
SELECT Customer_Name, SUM(Profit) AS Total_Profit
FROM sales_data
GROUP BY Customer_Name
ORDER BY Total_Profit DESC;


-- MONTHLY SALES RECORD
SELECT 
MONTH(Order_Date) AS Month,
SUM(Sales) AS Monthly_Sales
FROM sales_data
GROUP BY MONTH(Order_Date)
ORDER BY Month;


-- MONTHLY PROFIT TREND
SELECT 
MONTH(Order_Date) AS Month,
SUM(Profit) AS Monthly_Profit
FROM sales_data
GROUP BY MONTH(Order_Date)
ORDER BY Month;


-- YEARLY SALES
SELECT 
YEAR(Order_Date) AS Year,
SUM(Sales) AS Yearly_Sales
FROM sales_data
GROUP BY YEAR(Order_Date);


-- AVG DISCOUNT BY CATEGORY
SELECT Category, AVG(Discount) AS Avg_Discount
FROM sales_data
GROUP BY Category;

-- DISCOUNT VS SALES
SELECT Discount, SUM(Sales) AS Total_Sales
FROM sales_data
GROUP BY Discount
ORDER BY Discount;

-- DISCOUNT VS PROFIT
SELECT Discount, SUM(Profit) AS Total_Profit
FROM sales_data
GROUP BY Discount
ORDER BY Discount;


-- PAYMENT MODE ANALYSIS
SELECT Payment_Mode, SUM(Sales) AS Total_Sales
FROM sales_data
GROUP BY Payment_Mode
ORDER BY Total_Sales DESC;

SELECT Payment_Mode, SUM(Profit) AS Total_Profit
FROM sales_data
GROUP BY Payment_Mode;

-- TOP 5 PRODUCTS
SELECT Product, SUM(Sales) AS Total_Sales
FROM sales_data
GROUP BY Product
ORDER BY Total_Sales DESC
LIMIT 5;

-- BOTTOM 5 PRODUCTS
SELECT Product, SUM(Sales) AS Total_Sales
FROM sales_data
GROUP BY Product
ORDER BY Total_Sales ASC
LIMIT 5;

-- Most Sold Products by Quantity
SELECT Product, SUM(Quantity) AS Total_Quantity
FROM sales_data
GROUP BY Product
ORDER BY Total_Quantity DESC;

-- REGIONAL PERF
SELECT Region, COUNT(Order_ID) AS Total_Orders
FROM sales_data
GROUP BY Region;

SELECT Region, AVG(Sales) AS Avg_Sales
FROM sales_data
GROUP BY Region;

-- RANK PRODUCT BY SALES
SELECT Product,
SUM(Sales) AS Total_Sales,
RANK() OVER (ORDER BY SUM(Sales) DESC) AS Sales_Rank
FROM sales_data
GROUP BY Product;

