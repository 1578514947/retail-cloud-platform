USE ROLE SYSADMIN;
USE WAREHOUSE RETAIL_WH;
USE DATABASE RETAIL_DW;
USE SCHEMA RAW;


CREATE TABLE IF NOT EXISTS COUNTRIES (
    CountryID VARCHAR,
    CountryName VARCHAR,
    CountryCode VARCHAR
);


CREATE TABLE IF NOT EXISTS CITIES (
    CityID VARCHAR,
    CityName VARCHAR,
    Zipcode VARCHAR,
    CountryID VARCHAR
);


CREATE TABLE IF NOT EXISTS CUSTOMERS (
    CustomerID VARCHAR,
    FirstName VARCHAR,
    MiddleInitial VARCHAR,
    LastName VARCHAR,
    CityID VARCHAR,
    Address VARCHAR
);


CREATE TABLE IF NOT EXISTS EMPLOYEES (
    EmployeeID VARCHAR,
    FirstName VARCHAR,
    MiddleInitial VARCHAR,
    LastName VARCHAR,
    BirthDate VARCHAR,
    Gender VARCHAR,
    CityID VARCHAR,
    HireDate VARCHAR
);


CREATE TABLE IF NOT EXISTS CATEGORIES (
    CategoryID VARCHAR,
    CategoryName VARCHAR
);


CREATE TABLE IF NOT EXISTS PRODUCTS (
    ProductID VARCHAR,
    ProductName VARCHAR,
    Price VARCHAR,
    CategoryID VARCHAR,
    Class VARCHAR,
    ModifyDate VARCHAR,
    Resistant VARCHAR,
    IsAllergic VARCHAR,
    VitalityDays VARCHAR
);


CREATE TABLE IF NOT EXISTS SALES (
    SalesID VARCHAR,
    SalesPersonID VARCHAR,
    CustomerID VARCHAR,
    ProductID VARCHAR,
    Quantity VARCHAR,
    Discount VARCHAR,
    TotalPrice VARCHAR,
    SalesDate VARCHAR,
    TransactionNumber VARCHAR
);