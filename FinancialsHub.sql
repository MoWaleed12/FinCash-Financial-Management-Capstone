USE ElsewedySchoolSysDB_DEV;
GO

-- 1. جدول التصنيفات (Category)
CREATE TABLE Category (
    Id BIGINT IDENTITY(1,1) PRIMARY KEY,
    AmountMultiplier INT DEFAULT 1, -- (للعهدة 1، -1 للباقي)
    CategoryName NVARCHAR(MAX),
    OrderNumber INT,
    StatusId BIGINT -- Logical FK to dbo.Status(Id)
);

-- 2. جدول السجلات المالية (FinancialRecord)
CREATE TABLE FinancialRecord (
    Id BIGINT IDENTITY(1,1) PRIMARY KEY,
    RecordTitle NVARCHAR(MAX),
    Notes NVARCHAR(MAX), -- Nullable String
    CreatedByAccountId BIGINT, -- Logical FK to dbo.Account(Id)
    CreatedAt DATETIME DEFAULT SYSDATETIME()
);

-- 3. جدول العمليات (TransactionRecord)
CREATE TABLE TransactionRecord (
    Id BIGINT IDENTITY(1,1) PRIMARY KEY,
    TransactionDate DATE,
    FinancialRecordId BIGINT, -- Logical FK to FinancialRecord(Id)
    CategoryId BIGINT,        -- Logical FK to Category(Id)
    Amount DECIMAL(18,2),
    Description NVARCHAR(MAX)
);

-- 4. جدول الميديا (Media)
CREATE TABLE Media (
    Id BIGINT IDENTITY(1,1) PRIMARY KEY,
    FilePath NVARCHAR(MAX),
    RelatedEntity NVARCHAR(MAX), -- اسم الكيان المرتبط بيه
    RelatedEntityId BIGINT,      -- الـ Id الخاص بالسجل في الكيان ده
    UploadedAt DATETIME DEFAULT SYSDATETIME()
);