USE master;
 GO
 IF DB_ID(N'LAB5_HamBam') IS NULL
     CREATE DATABASE LAB5_HamBam;
 GO
 USE LAB5_HamBam;
 GO
 IF OBJECT_ID(N'dbo.HashHistory', N'U') IS NULL
 CREATE TABLE dbo.HashHistory (
     Id BIGINT IDENTITY(1,1) PRIMARY KEY,
     Algorithm VARCHAR(16) NOT NULL,
     InputType VARCHAR(10) NOT NULL,
     FileName NVARCHAR(260) NULL,
     HashValue CHAR(128) NOT NULL,
     CreatedAt DATETIME2(0) NOT NULL CONSTRAINT DF_HashHistory_CreatedAt DEFAULT SYSDATETIME()
 );
 GO
 IF OBJECT_ID(N'dbo.PasswordUsers', N'U') IS NULL
 CREATE TABLE dbo.PasswordUsers (
     Id INT IDENTITY(1,1) PRIMARY KEY,
     Username NVARCHAR(100) NOT NULL UNIQUE,
     PasswordHash VARCHAR(100) NOT NULL,
     CreatedAt DATETIME2(0) NOT NULL CONSTRAINT DF_PasswordUsers_CreatedAt DEFAULT SYSDATETIME()
 );
 GO
 IF OBJECT_ID(N'dbo.CertificateHistory', N'U') IS NULL
 CREATE TABLE dbo.CertificateHistory (
     Id INT IDENTITY(1,1) PRIMARY KEY,
     SubjectDN NVARCHAR(500) NOT NULL,
     SerialHex VARCHAR(64) NOT NULL,
     Sha256Fingerprint CHAR(64) NOT NULL,
     CreatedAt DATETIME2(0) NOT NULL CONSTRAINT DF_CertificateHistory_CreatedAt DEFAULT SYSDATETIME()
 );
 GO
 SELECT DB_NAME() AS DatabaseName;
 GO


-- Thực hiện trong SSMS bằng tài khoản quản trị sau khi chạy 01_TAO_CSDL.sql.
 -- Mật khẩu lab: LabUser@2026 - chỉ dùng trên máy cá nhân; nếu đổi thì gõ đúng mật khẩu mới trên
-- form kết nối.
 USE master;
 GO
 IF NOT EXISTS (SELECT 1 FROM sys.sql_logins WHERE name = N'lab5_user')
     CREATE LOGIN lab5_user WITH PASSWORD = 'LabUser@2026';
 GO
 USE LAB5_HamBam;
 GO
 IF NOT EXISTS (SELECT 1 FROM sys.database_principals WHERE name = N'lab5_user')
     CREATE USER lab5_user FOR LOGIN lab5_user;
 GO
 GRANT SELECT, INSERT ON OBJECT::dbo.HashHistory TO lab5_user;
 GRANT SELECT, INSERT ON OBJECT::dbo.PasswordUsers TO lab5_user;
 GRANT SELECT, INSERT ON OBJECT::dbo.CertificateHistory TO lab5_user;
 GO


USE LAB5_HamBam;
 GO
 SELECT TOP (20) Id, Algorithm, InputType, FileName, HashValue, CreatedAt
 FROM dbo.HashHistory ORDER BY Id DESC;
 SELECT TOP (20) Username, PasswordHash, CreatedAt
 FROM dbo.PasswordUsers ORDER BY Id DESC;
 SELECT TOP (20) SubjectDN, SerialHex, Sha256Fingerprint, CreatedAt
 FROM dbo.CertificateHistory ORDER BY Id DESC;
 GO
