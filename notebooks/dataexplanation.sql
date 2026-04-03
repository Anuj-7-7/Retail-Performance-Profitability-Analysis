-- created database 
CREATE DATABASE retail_project;
USE retail_project;

-- created table
CREATE TABLE superstore (
    Category TEXT,
    City TEXT,
    Country TEXT,
    Customer_ID TEXT,
    Customer_Name TEXT,
    Discount FLOAT,
    Market TEXT,
    Order_Date DATE,
    Order_ID TEXT,
    Order_Priority TEXT,
    Product_ID TEXT,
    Product_Name TEXT,
    Profit FLOAT,
    Quantity INT,
    Region TEXT,
    Row_ID INT,
    Sales FLOAT,
    Segment TEXT,
    Ship_Date DATE,
    Ship_Mode TEXT,superstore
    Shipping_Cost FLOAT,
    State TEXT,
    Sub_Category TEXT,
    Year INT,
    Market2 TEXT,
    weeknum INT,
    Profit_Margin FLOAT
);
-- loaded data usinng sql as import data was not working
SET GLOBAL local_infile = 1;
LOAD DATA INFILE 'C:/ProgramData/MySQL/MySQL Server 8.0/Uploads/superstore_cleaned.csv'
INTO TABLE superstore
FIELDS TERMINATED BY ','
ENCLOSED BY '"'
LINES TERMINATED BY '\n'
IGNORE 1 ROWS;

-- overall bsuiness overview :- 
SELECT 
    SUM(Sales) AS total_sales,
    SUM(Profit) AS total_profit,
    AVG(Profit_Margin) AS avg_profit_margin
FROM superstore;

-- profitss by region :-
SELECT 
    Region,
    SUM(Sales) AS total_sales,
    SUM(Profit) AS total_profit
FROM superstore
GROUP BY Region
ORDER BY total_profit DESC;

-- loss making categories 
SELECT 
    Category,
    SUM(Sales) AS total_sales,
    SUM(Profit) AS total_profit
FROM superstore
GROUP BY Category
ORDER BY total_profit ASC;

-- average profit with discount percetage : -
SELECT 
    Discount,
    AVG(Profit) AS avg_profit
FROM superstore
GROUP BY Discount
ORDER BY Discount;