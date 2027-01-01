-- =====================================================================
-- PROJECT   : Vehicle_Rental_Analysis Project
-- FILE      : 01_database_and_tables.sql
-- PURPOSE   : Create the project database and the three core tables
-- PREPARED BY: Rutuja Gadekar
-- =====================================================================

-- STEP 1: Create a database for this project
CREATE DATABASE VEHICLES_RENTAL;
USE VEHICLES_RENTAL;

-- ---------------------------------------------------------------------
-- STEP 2: Table 1 - Customers
-- ---------------------------------------------------------------------
CREATE TABLE CUSTOMERS (
    CUSTOMER_ID VARCHAR(50) PRIMARY KEY,
    CUSTOMER_NAME VARCHAR(100),
    CUSTOMER_TYPE VARCHAR(100),
    CITY VARCHAR(100),
    GENDER VARCHAR(20),
    AGE INT,
    MEMBERSHIP_TYPE VARCHAR(100)
);

-- ---------------------------------------------------------------------
-- STEP 3: Table 2 - Vehicles
-- ---------------------------------------------------------------------
CREATE TABLE VEHICLES (
    VEHICLE_ID VARCHAR(50) PRIMARY KEY,
    VEHICLE_TYPE VARCHAR(100),
    VEHICLE_MODEL VARCHAR(100),
    REGISTRATION_YEAR INT,
    DAILY_RATE FLOAT,
    SEATING_CAPACITY INT,
    FUEL_TYPE VARCHAR(50)
);

-- ---------------------------------------------------------------------
-- STEP 4: Table 3 - Rentals
-- ---------------------------------------------------------------------
CREATE TABLE RENTALS (
    RENTAL_ID VARCHAR(50) PRIMARY KEY,
    CUSTOMER_ID VARCHAR(50),
    VEHICLE_ID VARCHAR(50),
    PICKUP_DATE DATE,
    RETURN_DATE DATE,
    RENTAL_DAYS INT,
    GROSS_AMOUNT DECIMAL(12,2),
    DISCOUNT_PCT DECIMAL(5,2),
    NET_AMOUNT DECIMAL(12,2),
    PAYMENT_METHOD VARCHAR(50),
    BOOKING_STATUS VARCHAR(50),
    RATING DECIMAL(3,1),
    FOREIGN KEY (CUSTOMER_ID)
        REFERENCES CUSTOMERS(CUSTOMER_ID),

    FOREIGN KEY (VEHICLE_ID)
        REFERENCES VEHICLES(VEHICLE_ID)
);

-- Quick check after creation
SHOW TABLES;
SELECT * FROM CUSTOMERS;
SELECT * FROM VEHICLES;
SELECT * FROM RENTALS;
