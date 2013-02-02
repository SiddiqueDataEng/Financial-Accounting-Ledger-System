/*
 * Financial Accounting Ledger System
 * Project #12 - Complete Database Implementation
 * SQL Server 2008/2012
 * Technology: MSSQL, T-SQL
 * Created: 2012
 */

USE master;
GO

IF EXISTS (SELECT name FROM sys.databases WHERE name = 'AccountingDB')
BEGIN
    ALTER DATABASE AccountingDB SET SINGLE_USER WITH ROLLBACK IMMEDIATE;
    DROP DATABASE AccountingDB;
END
GO

CREATE DATABASE AccountingDB
ON PRIMARY
(
    NAME = 'AccountingDB_Data',
    FILENAME = 'C:\SQLData\AccountingDB_Data.mdf',
    SIZE = 100MB,
    MAXSIZE = 5GB,
    FILEGROWTH = 10MB
)
LOG ON
(
    NAME = 'AccountingDB_Log',
    FILENAME = 'C:\SQLData\AccountingDB_Log.ldf',
    SIZE = 50MB,
    MAXSIZE = 1GB,
    FILEGROWTH = 5MB
);
GO

ALTER DATABASE AccountingDB SET RECOVERY SIMPLE;
ALTER DATABASE AccountingDB SET AUTO_UPDATE_STATISTICS ON;
GO

USE AccountingDB;
GO

PRINT 'Database AccountingDB created successfully';
PRINT 'Project: Financial Accounting Ledger System';
PRINT 'Description: Double-entry accounting and audit trails implementation';
GO
