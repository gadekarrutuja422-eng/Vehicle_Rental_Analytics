-- =====================================================================
-- PROJECT   : Vehicle_Rental_Analysis Project
-- FILE      : Vehicle__business_insights_queries.sql
-- PURPOSE   : Answer vehicles, Rental & customer business questions using SQL
--             (joins, aggregation, filtering, grouping, subqueries)
-- PREPARED BY: Rutuja Gadekar
-- =====================================================================

-- =========================================
-- SECTION A: RENTAL REVENUE ANALYSIS
-- =========================================
-- 1.How many rentals are Completed, Cancelled,Pending?
SELECT booking_status,COUNT(*) AS total_rentals
FROM rentals
GROUP BY booking_status; -- com-2446,cancel-385,pen-169

-- 2.What is the total gross rental revenue
SELECT SUM(GROSS_AMOUNT) AS TOTAL_GROSS_REVENUE
FROM RENTALS
WHERE BOOKING_STATUS='completed'; -- Total - 49329254.00

-- 3.What is the total net rental revenue?
SELECT SUM(NET_AMOUNT) AS TOTAL_NET_REVENUE
FROM RENTALS
WHERE BOOKING_STATUS='completed'; -- Total - 45948220.00


-- 4.What is the average rental value?
SELECT AVG(NET_AMOUNT) AS AVERAGE_RENTAL_VALUE
FROM RENTALS
WHERE BOOKING_STATUS="completed"; -- Total - 18785.065413

-- 5.What is the total discount given?
SELECT SUM(GROSS_AMOUNT - NET_AMOUNT) AS TOTAL_DISCOUNT
FROM RENTALS
WHERE BOOKING_STATUS="completed"; -- Total dis- 3380984.00

-- 6.What is the average discount percentage?
SELECT AVG(DISCOUNT_PCT) AS AVERAGE_DISCOUNT_PERCENTAGE
FROM RENTALS
WHERE BOOKING_STATUS='completed'; -- Avg per - 6.8049

-- 7.What is the total rental revenue for each booking status?
SELECT BOOKING_STATUS,
       SUM(NET_AMOUNT) AS TOTAL_NET_REVENUE
FROM RENTALS
GROUP BY BOOKING_STATUS
ORDER BY TOTAL_NET_REVENUE DESC; -- Completed	45948270.00 , Cancelled	7244632.00 , Pending	3148451.00

-- 8.Which booking status generates the highest net revenue?
SELECT BOOKING_STATUS,
       SUM(NET_AMOUNT) AS TOTAL_NET_REVENUE
FROM RENTALS
GROUP BY BOOKING_STATUS
ORDER BY TOTAL_NET_REVENUE DESC
LIMIT 1;                        -- Completed	45948270.00

-- 9.What is the difference between total gross amount and total net amount?
SELECT 
    SUM(GROSS_AMOUNT) AS TOTAL_GROSS_AMOUNT,
    SUM(NET_AMOUNT) AS TOTAL_NET_AMOUNT,
    SUM(GROSS_AMOUNT) - SUM(NET_AMOUNT) AS DIFFERENCE
FROM RENTALS
WHERE BOOKING_STATUS='completed'; -- Total Gross-49329254.00 ,Total Net-45948270.00 , Difference -3380984.00

-- ====================================
-- SECTION B: CUSTOMER ANALYSIS
-- ====================================
-- 1.How many customers are there in each city?
SELECT CITY,
       COUNT(*) AS CUSTOMER_COUNT
FROM CUSTOMERS
GROUP BY CITY
ORDER BY CUSTOMER_COUNT DESC;

-- 2.Which city has the highest number of customers?
SELECT CITY,
       COUNT(*) AS CUSTOMER_COUNT
FROM CUSTOMERS
GROUP BY CITY
ORDER BY CUSTOMER_COUNT DESC
LIMIT 1;

-- 3.How many customers are there for each customer type?
SELECT CUSTOMER_TYPE,
       COUNT(*) AS CUSTOMER_COUNT
FROM CUSTOMERS
GROUP BY CUSTOMER_TYPE
ORDER BY CUSTOMER_COUNT DESC;

-- 4.Which customer type has the highest number of customers?
SELECT CUSTOMER_TYPE,
       COUNT(*) AS CUSTOMER_COUNT
FROM CUSTOMERS
GROUP BY CUSTOMER_TYPE
ORDER BY CUSTOMER_COUNT DESC
LIMIT 1;

-- 5.How many customers are there for each membership type?
SELECT MEMBERSHIP_TYPE,
       COUNT(*) AS CUSTOMER_COUNT
FROM CUSTOMERS
GROUP BY MEMBERSHIP_TYPE
ORDER BY CUSTOMER_COUNT DESC;

-- 6.Which membership type has the highest number of customers?
SELECT MEMBERSHIP_TYPE,
       COUNT(*) AS CUSTOMER_COUNT
FROM CUSTOMERS
GROUP BY MEMBERSHIP_TYPE
ORDER BY CUSTOMER_COUNT DESC
LIMIT 1;

-- 7.What is the average age of customers for each customer type?
SELECT CUSTOMER_TYPE,
       AVG(AGE) AS AVERAGE_AGE
FROM CUSTOMERS
GROUP BY CUSTOMER_TYPE;

-- 8.Which customer type generates the highest total net revenue?
SELECT C.CUSTOMER_TYPE,
       SUM(R.NET_AMOUNT) AS TOTAL_NET_AMOUNT
FROM CUSTOMERS AS C
JOIN RENTALS AS R
ON C.CUSTOMER_ID=R.CUSTOMER_ID
WHERE R.BOOKING_STATUS = 'Completed'
GROUP BY C.CUSTOMER_TYPE
ORDER BY TOTAL_NET_AMOUNT DESC
LIMIT 1;

-- 9.Top 10 customers which generates the highest total rental
SELECT C.CUSTOMER_NAME,
       COUNT(R.RENTAL_ID) AS TOTAL_RENTAL
FROM CUSTOMERS AS C
JOIN RENTALS AS R
ON C.CUSTOMER_ID=R.CUSTOMER_ID
GROUP BY C.CUSTOMER_NAME
ORDER BY TOTAL_RENTAL DESC
LIMIT 10;

-- ======================================
-- SECTION C: VEHICLE ANALYSIS
-- ======================================
-- 1.How many vehicles are available for each vehicle type?
SELECT VEHICLE_TYPE,
       COUNT(*) AS VEHICLE_COUNT
FROM VEHICLES
GROUP BY VEHICLE_TYPE
ORDER BY VEHICLE_COUNT DESC;

-- 2.Which vehicle type has the highest number of vehicles?
SELECT VEHICLE_TYPE,
       COUNT(*) AS VEHICLE_COUNT
FROM VEHICLES
GROUP BY VEHICLE_TYPE
ORDER BY VEHICLE_COUNT DESC LIMIT 4;

-- 3.How many vehicles are available for each fuel type?
SELECT FUEL_TYPE,
       COUNT(*) AS VEHICLE_COUNT
FROM VEHICLES
GROUP BY FUEL_TYPE
ORDER BY VEHICLE_COUNT DESC;

-- 4.Which fuel type has the highest number of vehicles?
SELECT FUEL_TYPE,
       COUNT(*) AS VEHICLE_COUNT
FROM VEHICLES
GROUP BY FUEL_TYPE
ORDER BY VEHICLE_COUNT DESC
LIMIT 1;

-- 5.What is the average daily rate for each vehicle type?
SELECT VEHICLE_TYPE,
       AVG(DAILY_RATE) AS AVERAGE_DAILY_RATE
FROM VEHICLES
GROUP BY VEHICLE_TYPE
ORDER BY AVERAGE_DAILY_RATE DESC;

-- 6.Which vehicle type has the highest average daily rate?
SELECT VEHICLE_TYPE,
       AVG(DAILY_RATE) AS AVERAGE_DAILY_RATE
FROM VEHICLES
GROUP BY VEHICLE_TYPE
ORDER BY AVERAGE_DAILY_RATE DESC
LIMIT 1;

-- 7.What is the average seating capacity for each vehicle type?
SELECT VEHICLE_TYPE,
       AVG(SEATING_CAPACITY) AS AVERAGE_SEATING_CAPACITY
FROM VEHICLES
GROUP BY VEHICLE_TYPE
ORDER BY AVERAGE_SEATING_CAPACITY DESC;

-- 8.Which registration year has the highest number of vehicles?
SELECT REGISTRATION_YEAR,
       COUNT(*) AS VEHICLE_COUNT
FROM VEHICLES
GROUP BY REGISTRATION_YEAR
ORDER BY VEHICLE_COUNT DESC
LIMIT 1;

-- =========================================
-- SECTION D: VEHICLE RENTAL PERFORMANCE
-- =========================================
-- 1.Which vehicle type has the highest rental volume?
SELECT V.VEHICLE_TYPE,
       COUNT(R.RENTAL_ID) AS RENTAL_VOLUME
FROM VEHICLES AS V
JOIN RENTALS AS R
ON V.VEHICLE_ID = R.VEHICLE_ID
GROUP BY V.VEHICLE_TYPE
ORDER BY RENTAL_VOLUME DESC
LIMIT 1;

-- 2.Which vehicle type generates the highest net revenue?
SELECT V.VEHICLE_TYPE,R.BOOKING_STATUS,
       SUM(R.NET_AMOUNT) AS TOTAL_NET_REVENUE
FROM VEHICLES AS V
JOIN RENTALS AS R
ON V.VEHICLE_ID = R.VEHICLE_ID
GROUP BY V.VEHICLE_TYPE,R.BOOKING_STATUS
HAVING R.BOOKING_STATUS = 'Completed'
ORDER BY TOTAL_NET_REVENUE DESC
LIMIT 1;

-- 3.Which vehicle type has the highest average rental value?
SELECT V.VEHICLE_TYPE,
       AVG(R.NET_AMOUNT) AS AVERAGE_RENTAL_VALUE
FROM VEHICLES AS V
JOIN RENTALS AS R
ON V.VEHICLE_ID = R.VEHICLE_ID
WHERE R.BOOKING_STATUS = 'Completed'
GROUP BY V.VEHICLE_TYPE
ORDER BY AVERAGE_RENTAL_VALUE DESC
LIMIT 1;

-- 4.Which fuel type generates the highest net revenue?
SELECT V.FUEL_TYPE,BOOKING_STATUS,
       SUM(R.NET_AMOUNT) AS TOTAL_NET_REVENUE
FROM VEHICLES AS V
JOIN RENTALS AS R
ON V.VEHICLE_ID = R.VEHICLE_ID
GROUP BY V.FUEL_TYPE,BOOKING_STATUS
HAVING R.BOOKING_STATUS = 'Completed'
ORDER BY TOTAL_NET_REVENUE DESC
LIMIT 1;

-- 5.Which fuel type has the highest rental volume?
SELECT V.FUEL_TYPE,
       COUNT(R.RENTAL_ID) AS RENTAL_VOLUME
FROM VEHICLES AS V
JOIN RENTALS AS R
ON V.VEHICLE_ID = R.VEHICLE_ID
GROUP BY V.FUEL_TYPE
ORDER BY RENTAL_VOLUME DESC
LIMIT 1;

-- 6.Which vehicle model generates the highest net revenue?
SELECT V.VEHICLE_MODEL,BOOKING_STATUS,
       SUM(R.NET_AMOUNT) AS TOTAL_NET_REVENUE
FROM VEHICLES AS V
JOIN RENTALS AS R
ON V.VEHICLE_ID = R.VEHICLE_ID
GROUP BY V.VEHICLE_MODEL,BOOKING_STATUS
HAVING R.BOOKING_STATUS = 'Completed'
ORDER BY TOTAL_NET_REVENUE DESC
LIMIT 1;

-- 7.Which vehicle has been rented the most?
SELECT VEHICLE_ID,
       COUNT(*) AS RENTAL_COUNT
FROM RENTALS
GROUP BY VEHICLE_ID
ORDER BY RENTAL_COUNT DESC
LIMIT 1;

-- 8.Which vehicles have never been rented?
SELECT VEHICLE_ID,
       VEHICLE_TYPE,
       VEHICLE_MODEL
FROM VEHICLES
WHERE VEHICLE_ID NOT IN (
    SELECT VEHICLE_ID
    FROM RENTALS
);

-- =========================================
-- SECTION E: PAYMENT & BOOKING ANALYSIS
-- =========================================
-- 1.How many rentals are made using each payment method?
SELECT PAYMENT_METHOD,
       COUNT(RENTAL_ID) AS RENTAL_COUNT
FROM RENTALS
GROUP BY PAYMENT_METHOD
ORDER BY RENTAL_COUNT DESC;

-- 2.Which payment method is most commonly used?
SELECT PAYMENT_METHOD,
       COUNT(*) AS RENTAL_COUNT
FROM RENTALS
GROUP BY PAYMENT_METHOD
ORDER BY RENTAL_COUNT DESC
LIMIT 1;

-- 3.What is the total net revenue for each payment method?
SELECT PAYMENT_METHOD,BOOKING_STATUS,
       SUM(NET_AMOUNT) AS TOTAL_NET_REVENUE
FROM RENTALS
GROUP BY PAYMENT_METHOD,BOOKING_STATUS
HAVING BOOKING_STATUS = 'Completed'
ORDER BY TOTAL_NET_REVENUE DESC;

-- 4.Which payment method generates the highest net revenue?
SELECT PAYMENT_METHOD,BOOKING_STATUS,
       SUM(NET_AMOUNT) AS TOTAL_NET_REVENUE
FROM RENTALS
GROUP BY PAYMENT_METHOD,BOOKING_STATUS
HAVING BOOKING_STATUS = 'Completed'
ORDER BY TOTAL_NET_REVENUE DESC
LIMIT 1;

-- 5.How many rentals are there for each booking status?
SELECT BOOKING_STATUS,
       COUNT(RENTAL_ID) AS RENTAL_COUNT
FROM RENTALS
GROUP BY BOOKING_STATUS
ORDER BY RENTAL_COUNT DESC;

-- 6.What is the cancellation rate for each customer type?
SELECT C.CUSTOMER_TYPE,
       COUNT(CASE WHEN R.BOOKING_STATUS = 'Cancelled' THEN 1 END) * 100.0
       / COUNT(R.RENTAL_ID) AS CANCELLATION_RATE
FROM CUSTOMERS C
JOIN RENTALS R
ON C.CUSTOMER_ID = R.CUSTOMER_ID
GROUP BY C.CUSTOMER_TYPE
ORDER BY CANCELLATION_RATE DESC;

-- ====================================
-- SECTION F: RATING & DATE ANALYSIS
-- ====================================
-- 1.Which FUEL type has the highest average customer rating?
SELECT V.FUEL_TYPE,
       AVG(R.RATING) AS AVERAGE_RATING
FROM VEHICLES  AS V
JOIN RENTALS AS R
ON V.VEHICLE_ID = R.VEHICLE_ID
GROUP BY V.FUEL_TYPE
ORDER BY AVERAGE_RATING DESC
LIMIT 1;

-- 2.Which vehicle type has the highest average customer rating?
SELECT V.VEHICLE_TYPE,
       AVG(R.RATING) AS AVERAGE_RATING
FROM VEHICLES  AS V
JOIN RENTALS AS R
ON V.VEHICLE_ID = R.VEHICLE_ID
GROUP BY V.VEHICLE_TYPE
ORDER BY AVERAGE_RATING DESC
LIMIT 1;

-- 3.Which month generated the highest net rental revenue?
SELECT DATE_FORMAT(PICKUP_DATE, '%Y-%m') AS MONTH,
       SUM(NET_AMOUNT) AS TOTAL_NET_REVENUE
FROM RENTALS
WHERE BOOKING_STATUS = 'Completed'
GROUP BY DATE_FORMAT(PICKUP_DATE, '%Y-%m')
ORDER BY TOTAL_NET_REVENUE DESC
LIMIT 1;

-- 4. Which customers generate the highest total completed rental revenue, and what is their revenue rank?
WITH customer_revenue AS (
    SELECT
        C.CUSTOMER_ID,
        C.CUSTOMER_NAME,
        SUM(R.NET_AMOUNT) AS TOTAL_REVENUE
    FROM CUSTOMERS C
    JOIN RENTALS R
        ON C.CUSTOMER_ID = R.CUSTOMER_ID
    WHERE R.BOOKING_STATUS = 'Completed'
    GROUP BY C.CUSTOMER_ID, C.CUSTOMER_NAME
)
SELECT
    CUSTOMER_ID,
    CUSTOMER_NAME,
    TOTAL_REVENUE,
    DENSE_RANK() OVER (
        ORDER BY TOTAL_REVENUE DESC
    ) AS REVENUE_RANK
FROM customer_revenue
ORDER BY REVENUE_RANK;

-- 5 Find the top 3 vehicles based on total rental count.
WITH vehicle_rental_count AS (
    SELECT
        V.VEHICLE_ID,
        V.VEHICLE_TYPE,
        V.VEHICLE_MODEL,
        COUNT(R.RENTAL_ID) AS TOTAL_RENTALS
    FROM VEHICLES V
    JOIN RENTALS R
        ON V.VEHICLE_ID = R.VEHICLE_ID
    GROUP BY
        V.VEHICLE_ID,
        V.VEHICLE_TYPE,
        V.VEHICLE_MODEL
),
ranked_vehicles AS (
    SELECT
        VEHICLE_ID,
        VEHICLE_TYPE,
        VEHICLE_MODEL,
        TOTAL_RENTALS,
        DENSE_RANK() OVER (
            ORDER BY TOTAL_RENTALS DESC
        ) AS RENTAL_RANK
    FROM vehicle_rental_count
)
SELECT *
FROM ranked_vehicles
WHERE RENTAL_RANK <= 3
ORDER BY RENTAL_RANK;
-- =====================================================================
-- SECTION E: REUSABLE VIEW FOR REPORTING / BI TOOLS
-- =====================================================================
-- 1. Create a view that joins three tables into one clean, reusable
-- dataset - handy for quick reporting or connecting to Excel/Power BI

CREATE VIEW VEHICLE_RENTAL_VIEW AS
SELECT
    R.RENTAL_ID,
    R.CUSTOMER_ID,
    C.CUSTOMER_NAME,
    C.CUSTOMER_TYPE,
    C.CITY,
    C.GENDER,
    C.AGE,
    C.MEMBERSHIP_TYPE,

    R.VEHICLE_ID,
    V.VEHICLE_TYPE,
    V.VEHICLE_MODEL,
    V.REGISTRATION_YEAR,
    V.DAILY_RATE,
    V.SEATING_CAPACITY,
    V.FUEL_TYPE,

    R.PICKUP_DATE,
    R.RETURN_DATE,
    R.RENTAL_DAYS,
    R.GROSS_AMOUNT,
    R.DISCOUNT_PCT,
    R.NET_AMOUNT,
    R.PAYMENT_METHOD,
    R.BOOKING_STATUS,
    R.RATING

FROM RENTALS AS R
JOIN CUSTOMERS AS C
    ON R.CUSTOMER_ID = C.CUSTOMER_ID
JOIN VEHICLES AS V
    ON R.VEHICLE_ID = V.VEHICLE_ID;
    
SELECT * 
FROM VEHICLE_RENTAL_VIEW
LIMIT 10;

-- Example usage of the view: Vehicle type-wise revenue:

SELECT
    VEHICLE_TYPE,
    SUM(NET_AMOUNT) AS TOTAL_NET_REVENUE
FROM VEHICLE_RENTAL_VIEW
WHERE BOOKING_STATUS = 'Completed'
GROUP BY VEHICLE_TYPE
ORDER BY TOTAL_NET_REVENUE DESC;

-- Example usage of the view: Customer type-wise revenue:

SELECT
    CUSTOMER_TYPE,
    SUM(NET_AMOUNT) AS TOTAL_NET_REVENUE
FROM VEHICLE_RENTAL_VIEW
WHERE BOOKING_STATUS = 'Completed'
GROUP BY CUSTOMER_TYPE
ORDER BY TOTAL_NET_REVENUE DESC;



select * from rentals;
select * from vehicles;