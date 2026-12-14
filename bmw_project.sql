use BMW_AutoInsights;

load data local infile 'C:\Users\Admin\BMW_AutoInsights_Cleaned.csv'
into table bmw_sales
fields terminated by ','
optionally enclosed by '"'
lines terminated by '\n'
ignore 1 lines
(Model ,Year, Region ,Color,
Fule_Type, Transmission,
Engine_Size_L, Mileage_KM,
Price_USD , Sales_Volume,
Sales_Classification);

describe bmw_sales;

alter table bmw_sales
rename column Fule_Type to Fuel_Type;

USE BMW_AutoInsights;

SHOW COLUMNS FROM bmw_sales;
ALTER TABLE bmw_sales
CHANGE COLUMN Fuel_Type Fule_Type VARCHAR(30);

use BMW_AutoInsights;
select count(*) as Total_Records
from bmw_sales;

show global variables like 'local_infile';

select count(*) as 	Total_Records
from bmw_sales;

select * from bmw_sales limit 10;

select
     count(*) - count(Model) as
Missing_Model,
     count(*) - count(Price_USD) as
Missing_Price,
     count(*) - count(Mileage_KM) as
Missing_Mileage
from bmw_sales;

select
count(*) as Total_Rows,
count(distinct Model , Year, Region, Color,
Fule_Type, Transmission,
Engine_Size_L,
Mileage_KM, Price_USD,
Sales_Volume,
Sales_Classification) as
Unique_Rows
from bmw_sales; 

select
MIN(Year) as Earliest_Year,
MAX(Year) as Lastest_Year,
MIN(Price_USD) as Minimum_Price,
MAX(Price_USD) as Maximum_Price,
MIN(Mileage_KM) as
Minimum_Mileage,
max(Mileage_KM) as
Maximum_Mileage
from bmw_sales;

select 
      Model,
      count(*) as Total_Records,
      sum(Sales_Volume )as
	Total_Sales,
       round(AVG(Price_USD), 2) as
	Average_Price
    from bmw_sales
    group by Model
    order by Total_Sales desc;
    select * from bmw_sales;
use bmw_autoinsights;

select 
	Region,
    count(*) as Total_Records,
    sum(Sales_Volume) as Total_Sales,
    round(avg(Price_USD),2) as Average_Price
    from bmw_sales
    group by Region
    order by Total_Sales desc;
    
    select
    Fule_Type,
    count(*) Total_Records,
    sum(Sales_Volume) as Total_Sales,
    round(avg(Price_USD),2) as Average_Price
    from bmw_sales
    group by Fule_Type
    order by Total_Sales desc;
    select Transmission,
    count(*) as Total_Records,
    sum(Sales_Volume) as Total_Sales,
    round(avg(Price_USD),2) as Average_Price
    from bmw_sales
    group by Transmission
    order by Total_Sales desc;
    
     select Sales_Classification,
    count(*) as Total_Records,
    sum(Sales_Volume) as Total_Sales,
    round(avg(Price_USD),2) as Average_Price,
    round(avg(Mileage_KM),2) as Average_Mileage
    from bmw_sales
    group by Sales_Classification
    order by Total_Sales desc;
    
    select 	Year,
    count(*) as Total_Records,
    sum(Sales_Volume) as Total_Sales,
    round(avg(Price_USD),2) as Average_Price
    from bmw_sales
    group by Year
    order by Year desc;
    
    select case 
          when Mileage_KM < 50000 then
	'Low Mileage'
          when Mileage_KM < 100000 then 'Medium Mileage'
          when Mileage_KM < 150000 then 'High Mileage'
          else 'Very High Mileage'
		end as Mileage_Category,
        count(*) as Total_Records,
        round(avg(Price_USD),2) as Average_Price,
        sum(Sales_Volume) as Total_Sales
	from bmw_sales
    group by Mileage_Category
    order by Total_Sales desc;
    
        select case 
          when Engine_Size_L< 2.0 then'Small Engine'
          when Engine_Size_L< 3.0 then 'Medium Engine'
          when Engine_Size_L< 4.0 then 'Large Engine'
          else 'Extra Large Engine'
		end as Engine_Category,
        count(*) as Total_Records,
        round(avg(Price_USD),2) as Average_Price,
        sum(Sales_Volume) as Total_Sales
	from bmw_sales
    group by Engine_Category
    order by Total_Sales desc;
    
    select 	Region,
    count(*) as Total_Records,
    sum(Sales_Volume) as Total_Sales,
    round(avg(Price_USD),2) as Average_Price,
    round(avg(Mileage_KM),2) as Average_Mileage
    from bmw_sales
    group by Region
    order by Total_Sales desc;
    
    
    
    use bmw_autoinsights;
    select 	Fule_Type,
    count(*) as Total_Records,
    sum(Sales_Volume) as Total_Sales,
    round(avg(Price_USD),2) as Average_Price
    from bmw_sales
    group by Fule_Type
    order by Total_Sales desc;
    
    select Model,
    sum(Sales_Volume) as Total_Sales,
    RANK() over ( order by sum(Sales_Volume)
    desc
    ) as Sales_Rank
    from bmw_sales
    group by Model;
    
    select Model,
    sum(Sales_Volume) as Total_Sales,
    dense_rank() over ( order by sum(Sales_Volume)
    desc
    ) as Dense_Sales_Rank
    from bmw_sales
    group by Model;
    
    with Model_Sales as ( select Model, sum(Sales_Volume) as Total_Sales
    from bmw_sales
    group by Model
    )
    select 
    model,Total_Sales 
    from Model_Sales
    where Total_Sales > (
    select avg(Total_Sales)
    from Model_Sales
    )
    order by Total_Sales desc;
    
    with Model_Sales as (
    select Model,
    sum(Sales_Volume) as Total_Sales
    from bmw_sales
    group by Model
    )
    select model,Total_Sales,
    case 
    when Total_Sales >= 23000000
    then 'High Sales'
    when Total_Sales >= 22000000
    then 'Medium Sales'
    else 'Low Sales'
    end as Sale_Category
    from Model_Sales
    order by Total_Sales desc;
    
    select model,
    round(avg(price_usd),2) as Average_Price
    from bmw_sales
    group by model
    having avg(price_usd) > (
    select avg(price_usd)
    from bmw_sales
    )
    order by Average_Price desc;
    
    select
    b1.model,
    b1.region,
    round(avg(b1.Price_USD),2) as Model_Average_Price
    from bmw_sales b1
    group by b1.Model, b1.Region
    having avg(b1.Price_USD) > (
    select avg(b2.Price_USD)
    from bmw_sales b2
    where b2.Region = b1.Region
    )
    order by Model_Average_Price desc;
    
    select
    model,
    Region,
    round(avg(price_usd),2) as Average_Price,
    rank() over(
    partition by Region
    order by avg(Price_USD) desc
    ) as Regional_Rank
    from bmw_sales
    group by Model , Region
    order by region , Regional_Rank;
    select
    model,region,
    round(avg(price_usd),2) as Average_Price,
    row_number() over(
    partition by region
    order by avg(price_usd) desc) as Row_Num
    from bmw_sales
    group by Model, Region
    order by Region, Row_Num;
    
    WITH Regional_Ranking AS (
    SELECT
        Model,
        Region,
        ROUND(AVG(Price_USD), 2) AS Average_Price,
        ROW_NUMBER() OVER (
            PARTITION BY Region
            ORDER BY AVG(Price_USD) DESC
        ) AS Row_Num
    FROM bmw_sales
    GROUP BY Model, Region
)
SELECT
    Model,
    Region,
    Average_Price
FROM Regional_Ranking
WHERE Row_Num = 1
ORDER BY Average_Price DESC;

select 
     Model,
     Region,
     round(avg(price_usd),2) as Average_Price,
     lag(round(avg(price_usd),2)) 
     over(
          partition by region
          order by avg(price_usd) desc
          ) as Previous_Model_Price
from bmw_sales
group by Model ,Region
order by Region ,Average_Price desc;

use bmw_autoinsights;

with Price_Comparison as(
	select
     Model,
     Region,
     round(avg(price_usd),2) as Average_Price,
     lag(round(avg(price_usd),2)) 
     over(
          partition by region
          order by avg(price_usd) desc
          ) as Previous_Model_Price
from bmw_sales
group by Model ,Region
)
select 
     Model,
     Region,
     Average_Price,
     Previous_Model_Price,
     round(
          Average_Price -
     Previous_Model_Price, 2
     ) as Price_Difference
from Price_Comparison
order by Region, Average_Price desc;

use bmw_autoinsights;

select 
      Model,
      Region,
      round(avg(Price_USD),2) AS
	Average_Price,
	lead(round(avg(Price_USD),2))
    over(
         partition by Region
         order by avg(Price_USD) desc
		) as Next_Model_Price
        
from bmw_sales
group by Model, REGION
order by Region, Average_Price desc;

with Next_Price as (
    select
       Model,
       Region,
       round(avg(Price_USD),2) AS
	Average_Price,
    
	  lead(round(avg(Price_USD),2))
      OVER(
            partition by Region
            order by avg(Price_USD) desc) as Next_Model_Price
            from bmw_sales
            group by Model, Region
            )
            select 
				Model,Region,Average_Price,
                round(
                    Next_Model_Price - Average_Price ,2)
                    as Next_Price_Difference
	from Next_Price
    order by Region, Average_Price desc;
    
    WITH Model_Analysis AS (
    SELECT
        Model,
        Region,
        ROUND(AVG(Price_USD), 2) AS Average_Price
    FROM bmw_sales
    GROUP BY Model, Region
)

SELECT
    Model,
    Region,
    Average_Price,

    FIRST_VALUE(Model) OVER (
        PARTITION BY Region
        ORDER BY Average_Price DESC
    ) AS Highest_Price_Model,

    FIRST_VALUE(Average_Price) OVER (
        PARTITION BY Region
        ORDER BY Average_Price DESC
    ) AS Highest_Average_Price

FROM Model_Analysis

ORDER BY Region, Average_Price DESC;

WITH Model_Analysis AS (
    SELECT
        Model,
        Region,
        ROUND(AVG(Price_USD), 2) AS Average_Price
    FROM bmw_sales
    GROUP BY Model, Region
)

SELECT
    Model,
    Region,
    Average_Price,

    last_value(Model) OVER (
        PARTITION BY Region
        ORDER BY Average_Price DESC
        rows between unbounded
        preceding
        and unbounded following
    ) AS Lowest_Average_Price
FROM Model_Analysis
ORDER BY Region, Average_Price DESC;

select 
    model,
    region,
    round(avg(price_usd),2) as Model_Average_Price,
    round(
    avg(avg(price_usd))
over ( PARTITION BY region) , 2) as Regional_Average_Price
from bmw_sales
group by Model, Region
order by Region , Model_Average_Price desc;
SELECT
    Model,
    Region,
    ROUND(AVG(Price_USD), 2) AS Model_Average_Price,

    ROUND(
        AVG(AVG(Price_USD)) OVER(PARTITION BY Region),
        2
    ) AS Regional_Average_Price,

    ROUND(
        AVG(Price_USD) -
        AVG(AVG(Price_USD)) OVER(PARTITION BY Region),
        2
    ) AS Price_Difference

FROM bmw_sales

GROUP BY Model, Region

ORDER BY Region, Price_Difference DESC;

SELECT
    Model,
    Region,
    Model_Average_Price,

    LAG(Model_Average_Price) OVER(
        PARTITION BY Region
        ORDER BY Model_Average_Price DESC
    ) AS Previous_Model_Price,

    ROUND(
        Model_Average_Price -
        LAG(Model_Average_Price) OVER(
            PARTITION BY Region
            ORDER BY Model_Average_Price DESC
        ), 2
    ) AS Price_Change

FROM (
    SELECT
        Model,
        Region,
        ROUND(AVG(Price_USD), 2) AS Model_Average_Price,
        round((( Model_Average_Price -Previous_Model_Price)
        / Previous_Model_Price) * 100, 2
        ) as Percentage_Price_Change
    FROM bmw_sales
    GROUP BY Model, Region
) AS Model_Summary
ORDER BY Region, Model_Average_Price DESC;

WITH Model_Prices AS (
    SELECT
        Model,
        Region,
        ROUND(AVG(Price_USD), 2) AS Model_Average_Price
    FROM bmw_sales
    GROUP BY Model, Region
),

Previous_Prices AS (
    SELECT
        Model,
        Region,
        Model_Average_Price,

        LAG(Model_Average_Price) OVER (
            PARTITION BY Region
            ORDER BY Model_Average_Price DESC
        ) AS Previous_Model_Price

    FROM Model_Prices
)

SELECT
    Model,
    Region,
    Model_Average_Price,
    Previous_Model_Price,

    ROUND(
        Model_Average_Price - Previous_Model_Price, 2
    ) AS Price_Change,

    ROUND(
        ((Model_Average_Price - Previous_Model_Price)
        / Previous_Model_Price) * 100, 2
    ) AS Percentage_Price_Change

FROM Previous_Prices
ORDER BY Region, Model_Average_Price DESC;


WITH Model_Prices AS (
    SELECT
        Model,
        Region,
        ROUND(AVG(Price_USD), 2) AS Model_Average_Price
    FROM bmw_sales
    GROUP BY Model, Region
),

Previous_Prices AS (
    SELECT
        Model,
        Region,
        Model_Average_Price,

        LAG(Model_Average_Price) OVER (
            PARTITION BY Region
            ORDER BY Model_Average_Price DESC
        ) AS Previous_Model_Price

    FROM Model_Prices
),

Price_Changes AS (
    SELECT
        Model,
        Region,
        Model_Average_Price,
        Previous_Model_Price,

        ROUND(
            Model_Average_Price - Previous_Model_Price, 2
        ) AS Price_Change

    FROM Previous_Prices
),

Ranked_Drops AS (
    SELECT
        *,
        ROW_NUMBER() OVER (
            PARTITION BY Region
            ORDER BY Price_Change ASC
        ) AS Drop_Rank

    FROM Price_Changes
    WHERE Price_Change IS NOT NULL
)

SELECT
    Model,
    Region,
    Model_Average_Price,
    Previous_Model_Price,
    Price_Change

FROM Ranked_Drops
WHERE Drop_Rank = 1
ORDER BY Region;

WITH Model_Prices AS (
    SELECT
        Model,
        Region,
        ROUND(AVG(Price_USD), 2) AS Model_Average_Price
    FROM bmw_sales
    GROUP BY Model, Region
),

Ranked_Models AS (
    SELECT
        Model,
        Region,
        Model_Average_Price,

        ROW_NUMBER() OVER (
            PARTITION BY Region
            ORDER BY Model_Average_Price DESC
        ) AS Price_Rank

    FROM Model_Prices
)

SELECT
    Model,
    Region,
    Model_Average_Price,
    Price_Rank

FROM Ranked_Models
WHERE Price_Rank = 1
ORDER BY Region;

WITH Model_Prices AS (
    SELECT Model, Region,
           ROUND(AVG(Price_USD), 2) AS Avg_Price
    FROM bmw_sales
    GROUP BY Model, Region
),
Ranked AS (
    SELECT *,
           DENSE_RANK() OVER (
               PARTITION BY Region
               ORDER BY Avg_Price DESC
           ) AS Price_Rank
    FROM Model_Prices
)
SELECT *
FROM Ranked
WHERE Price_Rank <= 3
ORDER BY Region, Price_Rank;

WITH Model_Prices AS (
    SELECT Model, Region,
           ROUND(AVG(Price_USD), 2) AS Avg_Price
    FROM bmw_sales
    GROUP BY Model, Region
),
Ranked AS (
    SELECT *,
           DENSE_RANK() OVER (
               PARTITION BY Region
               ORDER BY Avg_Price ASC
           ) AS Price_Rank
    FROM Model_Prices
)
SELECT *
FROM Ranked
WHERE Price_Rank <= 3
ORDER BY Region, Price_Rank;

SELECT
    Fule_Type,
    ROUND(AVG(Price_USD), 2) AS Average_Price,
    RANK() OVER (
        ORDER BY AVG(Price_USD) DESC
    ) AS Price_Rank
FROM bmw_sales
GROUP BY Fule_Type;

SELECT
    Fule_Type,
    SUM(Sales_Volume) AS Total_Sales,
    DENSE_RANK() OVER (
        ORDER BY SUM(Sales_Volume) DESC
    ) AS Sales_Rank
FROM bmw_sales
GROUP BY Fule_Type;

SELECT
    Transmission,
    COUNT(*) AS Total_Records,
    SUM(Sales_Volume) AS Total_Sales,
    ROUND(AVG(Price_USD), 2) AS Average_Price,
    ROUND(AVG(Mileage_KM), 2) AS Average_Mileage
FROM bmw_sales
GROUP BY Transmission
ORDER BY Total_Sales DESC;

SELECT
    Region,
    COUNT(*) AS Total_Records,
    SUM(Sales_Volume) AS Total_Sales,
    RANK() OVER (
        ORDER BY SUM(Sales_Volume) DESC
    ) AS Region_Rank
FROM bmw_sales
GROUP BY Region;

WITH Region_Sales AS (
    SELECT
        Region,
        SUM(Sales_Volume) AS Total_Sales
    FROM bmw_sales
    GROUP BY Region
)
SELECT
    Region,
    Total_Sales,
    ROUND(
        Total_Sales * 100.0 /
        SUM(Total_Sales) OVER (), 2
    ) AS Sales_Percentage
FROM Region_Sales
ORDER BY Sales_Percentage DESC;

SELECT
    Model,
    SUM(Sales_Volume) AS Total_Sales,
    ROUND(AVG(Price_USD), 2) AS Average_Price,
    DENSE_RANK() OVER (
        ORDER BY SUM(Sales_Volume) DESC
    ) AS Model_Rank
FROM bmw_sales
GROUP BY Model
ORDER BY Model_Rank;

SELECT
    Year,
    COUNT(*) AS Total_Records,
    SUM(Sales_Volume) AS Total_Sales,
    ROUND(AVG(Price_USD), 2) AS Average_Price
FROM bmw_sales
GROUP BY Year
ORDER BY Year;

WITH Yearly_Sales AS (
    SELECT
        Year,
        SUM(Sales_Volume) AS Total_Sales
    FROM bmw_sales
    GROUP BY Year
),
Previous_Sales AS (
    SELECT
        Year,
        Total_Sales,
        LAG(Total_Sales) OVER (
            ORDER BY Year
        ) AS Previous_Year_Sales
    FROM Yearly_Sales
)
SELECT
    Year,
    Total_Sales,
    Previous_Year_Sales,
    ROUND(
        (Total_Sales - Previous_Year_Sales)
        * 100.0 / Previous_Year_Sales, 2
    ) AS Growth_Percentage
FROM Previous_Sales
ORDER BY Year;

SELECT
    Year,
    ROUND(AVG(Price_USD), 2) AS Average_Price,
    ROUND(
        AVG(Price_USD) -
        LAG(AVG(Price_USD)) OVER (
            ORDER BY Year
        ), 2
    ) AS Price_Change
FROM bmw_sales
GROUP BY Year
ORDER BY Year;

SELECT
    Region,
    Fule_Type,
    COUNT(*) AS Total_Records,
    SUM(Sales_Volume) AS Total_Sales,
    ROUND(AVG(Price_USD), 2) AS Average_Price
FROM bmw_sales
GROUP BY Region, Fule_Type
ORDER BY Region, Total_Sales DESC;

SELECT
    CASE
        WHEN Mileage_KM < 50000 THEN 'Low Mileage'
        WHEN Mileage_KM < 100000 THEN 'Medium Mileage'
        WHEN Mileage_KM < 150000 THEN 'High Mileage'
        ELSE 'Very High Mileage'
    END AS Mileage_Category,
    COUNT(*) AS Total_Cars,
    ROUND(AVG(Price_USD), 2) AS Average_Price
FROM bmw_sales
GROUP BY Mileage_Category
ORDER BY Average_Price DESC;

SELECT
    CASE
        WHEN Engine_Size_L < 2.0 THEN 'Small Engine'
        WHEN Engine_Size_L < 3.0 THEN 'Medium Engine'
        WHEN Engine_Size_L < 4.0 THEN 'Large Engine'
        ELSE 'Extra Large Engine'
    END AS Engine_Category,
    COUNT(*) AS Total_Cars,
    ROUND(AVG(Price_USD), 2) AS Average_Price,
    SUM(Sales_Volume) AS Total_Sales
FROM bmw_sales
GROUP BY Engine_Category
ORDER BY Average_Price DESC;

SELECT
    Sales_Classification,
    COUNT(*) AS Total_Records,
    SUM(Sales_Volume) AS Total_Sales,
    ROUND(AVG(Price_USD), 2) AS Average_Price,
    ROUND(AVG(Mileage_KM), 2) AS Average_Mileage
FROM bmw_sales
GROUP BY Sales_Classification;

SELECT
    Model,
    ROUND(AVG(Mileage_KM), 2) AS Average_Mileage,
    ROUND(AVG(Price_USD), 2) AS Average_Price,
    DENSE_RANK() OVER (
        ORDER BY AVG(Mileage_KM) ASC
    ) AS Mileage_Rank
FROM bmw_sales
GROUP BY Model
ORDER BY Mileage_Rank;

WITH Model_Sales AS (
    SELECT
        Model,
        Region,
        SUM(Sales_Volume) AS Total_Sales
    FROM bmw_sales
    GROUP BY Model, Region
),
Ranked AS (
    SELECT *,
        ROW_NUMBER() OVER (
            PARTITION BY Region
            ORDER BY Total_Sales DESC
        ) AS Sales_Rank
    FROM Model_Sales
)
SELECT *
FROM Ranked
WHERE Sales_Rank = 1
ORDER BY Region;

SELECT
    CASE
        WHEN Price_USD < 50000 THEN 'Budget'
        WHEN Price_USD < 75000 THEN 'Mid Range'
        WHEN Price_USD < 100000 THEN 'Premium'
        ELSE 'Luxury'
    END AS Price_Category,
    COUNT(*) AS Total_Records,
    SUM(Sales_Volume) AS Total_Sales,
    ROUND(AVG(Price_USD), 2) AS Average_Price
FROM bmw_sales
GROUP BY Price_Category
ORDER BY Average_Price;
SELECT
    CASE
        WHEN Price_USD < 50000 THEN 'Budget'
        WHEN Price_USD < 75000 THEN 'Mid Range'
        WHEN Price_USD < 100000 THEN 'Premium'
        ELSE 'Luxury'
    END AS Price_Category,
    COUNT(*) AS Total_Records,
    SUM(Sales_Volume) AS Total_Sales,
    ROUND(AVG(Price_USD), 2) AS Average_Price
FROM bmw_sales
GROUP BY Price_Category
ORDER BY Average_Price;

SELECT
    COUNT(*) AS Total_Records,
    COUNT(DISTINCT Model) AS Total_Models,
    COUNT(DISTINCT Region) AS Total_Regions,
    SUM(Sales_Volume) AS Total_Sales_Volume,
    ROUND(AVG(Price_USD), 2) AS Average_Price,
    MIN(Price_USD) AS Minimum_Price,
    MAX(Price_USD) AS Maximum_Price,
    ROUND(AVG(Mileage_KM), 2) AS Average_Mileage,
    ROUND(AVG(Engine_Size_L), 2) AS Average_Engine_Size
FROM bmw_sales;
SELECT
    COUNT(*) AS Total_Records,
    COUNT(DISTINCT Model) AS Total_Models,
    COUNT(DISTINCT Region) AS Total_Regions,
    SUM(Sales_Volume) AS Total_Sales_Volume,
    ROUND(AVG(Price_USD), 2) AS Average_Price,
    MIN(Price_USD) AS Minimum_Price,
    MAX(Price_USD) AS Maximum_Price,
    ROUND(AVG(Mileage_KM), 2) AS Average_Mileage,
    ROUND(AVG(Engine_Size_L), 2) AS Average_Engine_Size
FROM bmw_sales;SELECT
    COUNT(*) AS Total_Records,
    COUNT(DISTINCT Model) AS Total_Models,
    COUNT(DISTINCT Region) AS Total_Regions,
    SUM(Sales_Volume) AS Total_Sales_Volume,
    ROUND(AVG(Price_USD), 2) AS Average_Price,
    MIN(Price_USD) AS Minimum_Price,
    MAX(Price_USD) AS Maximum_Price,SELECT
    COUNT(*) AS Total_Records,
    COUNT(DISTINCT Model) AS Total_Models,
    COUNT(DISTINCT Region) AS Total_Regions,
    SUM(Sales_Volume) AS Total_Sales_Volume,
    ROUND(AVG(Price_USD), 2) AS Average_Price,
    MIN(Price_USD) AS Minimum_Price,
    MAX(Price_USD) AS Maximum_Price,
    ROUND(AVG(Mileage_KM), 2) AS Average_Mileage,
    ROUND(AVG(Engine_Size_L), 2) AS Average_Engine_Size
FROM bmw_sales;
    