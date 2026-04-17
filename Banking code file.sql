DROP DATABASE IF EXISTS BankingDB;
GO

CREATE DATABASE BankingDB;
GO

USE BankingDB;
GO


CREATE TABLE Customers (
    CustomerID INT PRIMARY KEY IDENTITY(1,1),
    Name NVARCHAR(50),
    City NVARCHAR(50)
);

CREATE TABLE Accounts (
    AccountID INT PRIMARY KEY IDENTITY(1001,1),
    CustomerID INT,
    Balance DECIMAL(10,2),
    FOREIGN KEY (CustomerID) REFERENCES Customers(CustomerID)
);

CREATE TABLE Transactions (
    TransactionID INT PRIMARY KEY IDENTITY(1,1),
    AccountID INT,
    Amount DECIMAL(10,2),
    TransactionType NVARCHAR(10),
    TransactionDate DATETIME DEFAULT GETDATE(),
    FOREIGN KEY (AccountID) REFERENCES Accounts(AccountID)
);


INSERT INTO Customers (Name, City)
VALUES ('Disha', 'Mumbai'), ('Rahul', 'Delhi');

INSERT INTO Accounts (CustomerID, Balance)
VALUES (1, 10000), (2, 20000);

INSERT INTO Transactions (AccountID, Amount, TransactionType)
VALUES 
(1001, 5000, 'Deposit'),
(1002, 2000, 'Withdraw');


SELECT * FROM Accounts;
SELECT * FROM Transactions;

ALTER DATABASE BankingDB
SET RECOVERY FULL;

BACKUP DATABASE BankingDB
TO DISK = 'C:\Backup\BankingDB_Full.bak'
WITH FORMAT;

UPDATE Accounts
SET Balance = Balance - 1000
WHERE AccountID = 1001;

INSERT INTO Transactions (AccountID, Amount, TransactionType)
VALUES (1001, 1000, 'Withdraw');

BACKUP DATABASE BankingDB
TO DISK = 'C:\Backup\BankingDB_Diff.bak'
WITH DIFFERENTIAL;

BACKUP LOG BankingDB
TO DISK = 'C:\Backup\BankingDB_Log.trn';

DELETE FROM Transactions;
DELETE FROM Accounts;

SELECT * FROM Accounts;

USE master;
GO

ALTER DATABASE BankingDB
SET SINGLE_USER WITH ROLLBACK IMMEDIATE;

RESTORE DATABASE BankingDB
FROM DISK = 'C:\Backup\BankingDB_Full.bak'
WITH REPLACE, NORECOVERY;

RESTORE DATABASE BankingDB
FROM DISK = 'C:\Backup\BankingDB_Diff.bak'
WITH NORECOVERY;

RESTORE LOG BankingDB
FROM DISK = 'C:\Backup\BankingDB_Log.trn'
WITH RECOVERY;

SELECT * FROM Accounts;
SELECT * FROM Transactions;