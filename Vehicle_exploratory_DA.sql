-- =====================================================================
-- PROJECT   : Vehicle_Rental_Analysis Project
-- FILE      : Vehicle_exploratory_DA.sql
-- PURPOSE   : basic exploration to understand the data.
-- PREPARED BY: Rutuja Gadekar 
-- =====================================================================
USE vehicles_rental;

-----------------------------------------------------------------------
-- STEP1: Data Validation & Data Quality
--  Validate the import worked before moving to analysis
-- ---------------------------------------------------------------------
#1. How many customers are present
SELECT COUNT(*) AS total_CUSTOMERS FROM CUSTOMERS;

#2. How many vehicles are present
SELECT COUNT(*) AS total_VEHICLES FROM VEHICLES;

#3. How many rentals are present
SELECT COUNT(*) AS total_RENTALS FROM RENTALS;

-- Row counts should be approximately 500 customers ,100 vehicles and 3000 rentals

# Q4. Are there any duplicate customer IDs?
SELECT customer_id, COUNT(*) AS duplicate_count
FROM customers
GROUP BY customer_id
HAVING COUNT(*) > 1;

#Q5. Are there any duplicate vehicles IDs?
SELECT vehicle_id, COUNT(*) AS duplicate_count
FROM vehicles
GROUP BY vehicle_id
HAVING COUNT(*) > 1;

#Q6. Are there any duplicate rentals IDs?
SELECT rental_id, COUNT(*) AS duplicate_count
FROM rentals
GROUP BY rental_id
HAVING COUNT(*) > 1;

-- in 3  table duplicate ID's is not occur 

#Q7-- Sanity check: every RENTALS should map to a real CUSTOMERS
-- (this should return 0 rows if the import and foreign key are correct)
SELECT R.rental_id, R.customer_id
FROM RENTALS R
LEFT JOIN CUSTOMERS C ON R.CUSTOMER_id = C.CUSTOMER_id
WHERE C.CUSTOMER_id IS NULL;

-- Every rental should map to a real vehicle
SELECT R.rental_id, R.vehicle_id
FROM RENTALS R
LEFT JOIN VEHICLES V ON R.VEHICLE_id = V.VEHICLE_id
WHERE V.VEHICLE_id IS NULL;

-- Note:here is not any null value in the overall data.

-- Q7. Date range covered by the transactions
SELECT
    MIN(pickup_date) AS earliest_pickup_vehicle,
    MAX(pickup_date) AS latest_pickup_vehicle
FROM rentals;

SELECT
    MIN(return_date) AS earliest_return_vehicle,
    MAX(return_date) AS latest_return_vehicle
FROM rentals;

-- Q8. Check for missing / NULL values in key columns
SELECT * FROM CUSTOMERS;
SELECT
	SUM(CASE WHEN customer_id IS NULL THEN 1 ELSE 0 END) AS missing_customer_id,
    SUM(CASE WHEN customer_name IS NULL THEN 1 ELSE 0 END) AS missing_name,
    SUM(CASE WHEN customer_type IS NULL THEN 1 ELSE 0 END) AS missing_customer_type,
    SUM(CASE WHEN city IS NULL THEN 1 ELSE 0 END) AS missing_city,
    SUM(CASE WHEN gender IS NULL THEN 1 ELSE 0 END) AS missing_gender,
	SUM(CASE WHEN age IS NULL THEN 1 ELSE 0 END) AS missing_age,
    SUM(CASE WHEN membership_type IS NULL THEN 1 ELSE 0 END) AS missing_membership_type
FROM customers;

SELECT * FROM VEHICLES;
SELECT
	SUM(CASE WHEN vehicle_id IS NULL THEN 1 ELSE 0 END) AS missing_vehicle_id,
    SUM(CASE WHEN vehicle_type IS NULL THEN 1 ELSE 0 END) AS missing_vehicle_type,
    SUM(CASE WHEN vehicle_model IS NULL THEN 1 ELSE 0 END) AS missing_vehicle_model,
    SUM(CASE WHEN REGISTRATION_YEAR IS NULL THEN 1 ELSE 0 END) AS missing_registration_year,
    SUM(CASE WHEN daily_rate IS NULL THEN 1 ELSE 0 END) AS missing_daily_rate,
    SUM(CASE WHEN seating_capacity IS NULL THEN 1 ELSE 0 END) AS missing_seating_capacity,
	SUM(CASE WHEN fuel_type IS NULL THEN 1 ELSE 0 END) AS missing_fuel_type
FROM vehicles;

select * from rentals;
SELECT
	SUM(CASE WHEN rental_id IS NULL THEN 1 ELSE 0 END) AS missing_rental_id,
	SUM(CASE WHEN customer_id IS NULL THEN 1 ELSE 0 END) AS missing_customer_id,
	SUM(CASE WHEN vehicle_id IS NULL THEN 1 ELSE 0 END) AS missing_vehicle_id,
	SUM(CASE WHEN pickup_date IS NULL THEN 1 ELSE 0 END) AS missing_pickup_date,
    SUM(CASE WHEN return_date IS NULL THEN 1 ELSE 0 END) AS missing_return_date,
    SUM(CASE WHEN rental_days IS NULL THEN 1 ELSE 0 END) AS missing_rental_days,
    SUM(CASE WHEN gross_amount IS NULL THEN 1 ELSE 0 END) AS missing_gross_amount,
    SUM(CASE WHEN discount_pct IS NULL THEN 1 ELSE 0 END) AS missing_discount_pct,
    SUM(CASE WHEN net_amount IS NULL THEN 1 ELSE 0 END) AS missing_net_amount,
    SUM(CASE WHEN payment_method IS NULL THEN 1 ELSE 0 END) AS missing_payment_method,
	SUM(CASE WHEN booking_status IS NULL THEN 1 ELSE 0 END) AS missing_booking_status,
    SUM(CASE WHEN rating IS NULL THEN 1 ELSE 0 END) AS misssing_rating
FROM rentals;
-- Note:here is not any null value in the overall data.

-- ------------------------------------------------------------------------------------
-- STEP2 : Basic data exploration to understand the data before answering business questions
-- ======================================================================================
-- 1. Preview a sample of each table
SELECT * FROM CUSTOMERS LIMIT 10;
SELECT * FROM VEHICLES LIMIT 10;
SELECT * FROM RENTALS LIMIT 10;

-- 2. Distinct values used to understand categorical columns
SELECT DISTINCT customer_name FROM customers;
SELECT DISTINCT customer_type FROM customers; -- Individual,Tourist,Corporate
SELECT DISTINCT city from customers;
SELECT DISTINCT gender FROM customers; -- Female,Male
SELECT DISTINCT age FROM customers; 
SELECT DISTINCT membership_type FROM customers;-- Regular,Silver,Gold,Platinum 


SELECT DISTINCT vehicle_model FROM vehicles;-- Maruti Swift,Hyundai Verna,Mahindra XUV700,Toyota Innova,Mercedes C-Class,Kia Carnival
SELECT DISTINCT vehicle_type FROM vehicles; -- Hatchback,Sedan,SUV,MUV,Luxury,Van
SELECT DISTINCT registration_year FROM vehicles;-- 2022,2019,2020,2025,2021,2024,2023
SELECT DISTINCT daily_rate FROM vehicles;
SELECT DISTINCT seating_capacity FROM vehicles;-- 5,7,8
SELECT DISTINCT fuel_type FROM vehicles; -- Diesel,Petrol,Electric,CNG

SELECT DISTINCT payment_method FROM rentals; -- Credit Card,Net Banking,Debit Card,Cash,UPI 
SELECT DISTINCT booking_status FROM rentals; -- Completed,Cancelled,Pending
SELECT DISTINCT rating FROM rentals; -- 4.0,1.0,3.0,5.0,2.0


-- 3. Basic statistics on transaction net_amount
SELECT
    MIN(net_amount)                  AS min_net_amount,
    MAX(net_amount)                  AS max_net_amount,
    ROUND(AVG(net_amount), 2)        AS avg_net_amount
FROM rentals
WHERE booking_status = 'Completed';  #GIVES ONLY COMPLETED TRANSACTION MIN,MAX,AVG AMOUNT.

SELECT ROUND(AVG(NET_AMOUNT),2) AS AVG_NET_AMOUNT FROM rentals;  #GIVES THE ALL COMPLETED, CANCELLED,pending BOOKING STATUS FOR AVG AMOUNT
