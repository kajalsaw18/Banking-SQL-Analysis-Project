-- Create Database

CREATE DATABASE BankingDB;
USE BankingDB;

-- Create Customers Table

CREATE TABLE Customers(
Customer_ID INT PRIMARY KEY,
Customer_Name VARCHAR(50),
Date_of_Birth DATE,
Phone VARCHAR(15),
City VARCHAR(30)
);

-- Insert Customers

INSERT INTO Customers VALUES
(101,"Rahul Sharma","2001-05-12","9876543210","Delhi"),
(102,"Priya Singh","2002-08-20","9876543211","Mumbai"),
(103,"Aman Kumar","2000-03-15","9876543212","Delhi"),
(104,"Neha Verma","2001-11-10","9876543213","Kolkata"),
(105,"Rohit Gupta","1999-07-25","9876543214","Delhi"),
(106,"Anjali Mehta","2002-01-18","9876543215","Pune"),
(107,"Vikas Yadav","1998-09-30","9876543216","Mumbai"),
(108,"Pooja Sharma","2000-12-05","9876543217","Delhi"),
(109,"Karan Malhotra","1999-04-22","9876543218","Jaipur"),
(110,"Simran Kaur","2001-06-14","9876543219","Delhi");

-- Create Accounts Table

CREATE TABLE Accounts(
Account_ID INT PRIMARY KEY,
Customer_ID INT,
Account_Type VARCHAR(20),
Balance DECIMAL(12,2),
Branch VARCHAR(30),
FOREIGN KEY (Customer_ID) REFERENCES Customers(Customer_ID)
);

-- Insert Accounts

INSERT INTO Accounts VALUES
(1001,101,"Savings",75000,"Delhi"),
(1002,102,"Current",120000,"Mumbai"),
(1003,103,"Savings",45000,"Delhi"),
(1004,104,"Savings",90000,"Kolkata"),
(1005,105,"Current",150000,"Delhi"),
(1006,106,"Savings",60000,"Pune"),
(1007,107,"Savings",35000,"Mumbai"),
(1008,108,"Savings",110000,"Delhi"),
(1009,109,"Current",80000,"Jaipur"),
(1010,110,"Savings",55000,"Delhi");

-- Create Transactional Table

CREATE TABLE Transactions (
Transaction_ID INT PRIMARY KEY,
Account_ID INT,
Transaction_Type VARCHAR(20),
Amount DECIMAL(12,2),
Transaction_Date DATE,
FOREIGN KEY (Account_ID) REFERENCES Accounts(Account_ID)
);

-- Insert Transactions

INSERT INTO Transactions VALUES
(1,1001,"Deposit",20000,"2026-01-10"),
(2,1001,"Withdrawal",5000,"2026-01-15"),
(3,1002,"Deposit",50000,"2026-01-12"),
(4,1003,"Withdrawal",10000,"2026-01-18"),
(5,1004,"Deposit",30000,"2026-02-05"),
(6,1005,"Deposit",70000,"2026-02-10"),
(7,1006,"Withdrawal",5000,"2026-02-15"),
(8,1007,"Deposit",15000,"2026-02-20"),
(9,1008,"Withdrawal",20000,"2026-03-01"),
(10,1009,"Deposit",25000,"2026-03-05"),
(11,1010,"Deposit",10000,"2026-03-10"),
(12,1001,"Deposit",15000,"2026-03-15");

-- Create Loans Table

CREATE TABLE Loans(
Loan_ID INT PRIMARY KEY,
Customer_ID INT,
Loan_Type VARCHAR(30),
Loan_Amount DECIMAL(12,2),
Interest_Rate DECIMAL(5,2),
Loan_Status VARCHAR(20),
FOREIGN KEY (Customer_ID) REFERENCES Customers(Customer_ID)
);

-- Insert Loans

INSERT INTO Loans VALUES
(501,101,"Home Loan",5000000,7.50,"Approved"),
(502,103,"Educational Loan",800000,8.00,"Approved"),
(503,105,"Car Loan",1200000,9.00,"Pending"),
(504,107,"Personal Loan",500000,11.00,"Approved"),
(505,109,"Home Loan",3500000,7.25,"Approved"),
(506,102,"Personal Loan",300000,10.50,"Rejected");

-- Q-1 Display all customers

SELECT * FROM Customers;

-- Q-2 Find customers from Delhi

SELECT * FROM customers
WHERE city = "Delhi"; 

-- Q-3 Display all savings accounts

SELECT * FROM Accounts 
WHERE Account_Type = "Savings"; 

-- Q-4 Find account with balance above 50,000

SELECT Account_ID, Balance FROM Accounts
WHERE Balance > 50000; 

-- Q-5 Find the highest account balance

SELECT max(Balance) AS Highest_Balance
FROM Accounts;

-- Q-6 Find the average account balance

SELECT avg(Balance) AS Average_Balance 
FROM Accounts;

-- Q-7 Calculate total money in all accounts

SELECT sum(Balance) AS Total_Balance 
FROM Accounts;

-- Q-8 Count customers by city

SELECT City, COUNT(*) AS
Total_customers
FROM Customers
GROUP BY City;

-- Q-9 Show customer and account details

SELECT
Customers.Customer_Name,
Accounts.Account_ID,
Accounts.Account_Type,
Accounts.BAlance
FROM Customers
JOIN Accounts ON Customers.Customer_ID = Accounts.Customer_ID;

-- Q-10 Find customers having balance above 1 lakh

SELECT
Customers.Customer_Name,
Accounts.Balance
FROM Customers
JOIN Accounts ON Customers.Customer_ID = Accounts.Customer_ID
WHERE Accounts.Balance > 100000;

-- Q-11 Find total deposits

SELECT SUM(Amount) AS Total_Deposits
FROM Transactions
WHERE Transaction_Type = "Deposit";

-- Q-12 Find total withdrawals

SELECT SUM(Amount) AS Total_Withdrawals
FROM Transactions
WHERE Transaction_Type = "Withdrawal"; 

-- Q-13 Display all approved loans

SELECT * FROM Loans
WHERE Loan_Status = "Approved";

-- Q-14 Find the higest loan amount

SELECT max(Loan_Amount) AS Highest_Loan
FROM Loans;

-- Q-15 Find customers who have taken loans  

SELECT 
Customers.Customer_Name,
Loans.Loan_Type,
Loans.Loan_Amount
FROM Customers
JOIN Loans ON Customers.Customer_ID = Loans.Customer_ID;

-- Q-16 Find total approved loan amount

SELECT sum(Loan_Amount) AS 
Total_Approved_Loan
FROM Loans
WHERE Loan_Status = "Approved";

-- Q-17 Count loans by loan type 

SELECT Loan_Type, Count(*) AS
Total_Loans
FROM Loans
GROUP BY Loan_Type;

-- Q-18 Find customers with both an account and a loan

SELECT DISTINCT Customers.Customer_Name
FROM Customers
JOIN Accounts ON Customers.Customer_ID = Accounts.Customer_ID
JOIN Loans ON Customers.Customer_ID = Loans.Customer_ID;

-- Q-19 Find the branch with the highest total balance

SELECT Branch, sum(Balance) AS 
Highest_Total_Balance
FROM Accounts
GROUP BY Branch
ORDER BY Highest_Total_Balance DESC
LIMIT 1;

-- Q-20 Complete banking report

SELECT
C.Customer_Name,
A.Account_ID,
A.Account_Type,
A.Balance,
A.Branch,
L.Loan_Type,
L.Loan_Amount,
L.Loan_Status
FROM Customers C 
LEFT JOIN Accounts A ON C.Customer_ID = A.Customer_ID
LEFT JOIN Loans L ON C.Customer_ID = L.Customer_ID;








