
SET NOCOUNT ON;
SET XACT_ABORT ON;
BEGIN TRANSACTION;

IF OBJECT_ID(N'[dbo].[FK_Companies_Customers_CustomerID]', N'F') IS NOT NULL ALTER TABLE [dbo].[Companies] DROP CONSTRAINT [FK_Companies_Customers_CustomerID];
IF OBJECT_ID(N'[dbo].[FK_Individuals_Customers_CustomerID]', N'F') IS NOT NULL ALTER TABLE [dbo].[Individuals] DROP CONSTRAINT [FK_Individuals_Customers_CustomerID];
IF OBJECT_ID(N'[dbo].[FK_Orders_Customers_CustomerID]', N'F') IS NOT NULL ALTER TABLE [dbo].[Orders] DROP CONSTRAINT [FK_Orders_Customers_CustomerID];
IF OBJECT_ID(N'[dbo].[FK_Orders_Employees_EmployeeID]', N'F') IS NOT NULL ALTER TABLE [dbo].[Orders] DROP CONSTRAINT [FK_Orders_Employees_EmployeeID];
IF OBJECT_ID(N'[dbo].[FK_Products_ProductCategories_CategoryID]', N'F') IS NOT NULL ALTER TABLE [dbo].[Products] DROP CONSTRAINT [FK_Products_ProductCategories_CategoryID];
IF OBJECT_ID(N'[dbo].[FK_ProductDetails_Products_ProductID]', N'F') IS NOT NULL ALTER TABLE [dbo].[ProductDetails] DROP CONSTRAINT [FK_ProductDetails_Products_ProductID];
IF OBJECT_ID(N'[dbo].[FK_ProductDetails_Parts_PartID]', N'F') IS NOT NULL ALTER TABLE [dbo].[ProductDetails] DROP CONSTRAINT [FK_ProductDetails_Parts_PartID];
IF OBJECT_ID(N'[dbo].[FK_ProductPrices_Products_ProductID]', N'F') IS NOT NULL ALTER TABLE [dbo].[ProductPrices] DROP CONSTRAINT [FK_ProductPrices_Products_ProductID];
IF OBJECT_ID(N'[dbo].[FK_PartSupplies_Parts_PartID]', N'F') IS NOT NULL ALTER TABLE [dbo].[PartSupplies] DROP CONSTRAINT [FK_PartSupplies_Parts_PartID];
IF OBJECT_ID(N'[dbo].[FK_PartSupplies_Suppliers_SupplierID]', N'F') IS NOT NULL ALTER TABLE [dbo].[PartSupplies] DROP CONSTRAINT [FK_PartSupplies_Suppliers_SupplierID];
IF OBJECT_ID(N'[dbo].[FK_ProductionOrders_Products_ProductID]', N'F') IS NOT NULL ALTER TABLE [dbo].[ProductionOrders] DROP CONSTRAINT [FK_ProductionOrders_Products_ProductID];
IF OBJECT_ID(N'[dbo].[FK_ProductionAllocations_ProductionOrders_ProductionOrderID]', N'F') IS NOT NULL ALTER TABLE [dbo].[ProductionAllocations] DROP CONSTRAINT [FK_ProductionAllocations_ProductionOrders_ProductionOrderID];
IF OBJECT_ID(N'[dbo].[FK_ProductionAllocations_Orders_OrderID]', N'F') IS NOT NULL ALTER TABLE [dbo].[ProductionAllocations] DROP CONSTRAINT [FK_ProductionAllocations_Orders_OrderID];
IF OBJECT_ID(N'[dbo].[FK_ProductionAllocations_Products_ProductID]', N'F') IS NOT NULL ALTER TABLE [dbo].[ProductionAllocations] DROP CONSTRAINT [FK_ProductionAllocations_Products_ProductID];
IF OBJECT_ID(N'[dbo].[FK_Parts_PartCategories_CategoryID]', N'F') IS NOT NULL ALTER TABLE [dbo].[Parts] DROP CONSTRAINT [FK_Parts_PartCategories_CategoryID];
IF OBJECT_ID(N'[dbo].[FK_ProductStockBalances_ProductionOrders_ProductionID]', N'F') IS NOT NULL ALTER TABLE [dbo].[ProductStockBalances] DROP CONSTRAINT [FK_ProductStockBalances_ProductionOrders_ProductionID];
IF OBJECT_ID(N'[dbo].[FK_OrderStatuses_Orders_OrderID]', N'F') IS NOT NULL ALTER TABLE [dbo].[OrderStatuses] DROP CONSTRAINT [FK_OrderStatuses_Orders_OrderID];
IF OBJECT_ID(N'[dbo].[FK_Parts_PartUnits_UnitID]', N'F') IS NOT NULL ALTER TABLE [dbo].[Parts] DROP CONSTRAINT [FK_Parts_PartUnits_UnitID];
IF OBJECT_ID(N'[dbo].[FK_PartsStockBalances_PartOrders_PartOrderID]', N'F') IS NOT NULL ALTER TABLE [dbo].[PartsStockBalances] DROP CONSTRAINT [FK_PartsStockBalances_PartOrders_PartOrderID];
IF OBJECT_ID(N'[dbo].[FK_EmployeeAbsences_AbsenceTypes_AbsenceTypeID]', N'F') IS NOT NULL ALTER TABLE [dbo].[EmployeeAbsences] DROP CONSTRAINT [FK_EmployeeAbsences_AbsenceTypes_AbsenceTypeID];
IF OBJECT_ID(N'[dbo].[FK_PartsStockBalances_ProductionOrders_ProductionID]', N'F') IS NOT NULL ALTER TABLE [dbo].[PartsStockBalances] DROP CONSTRAINT [FK_PartsStockBalances_ProductionOrders_ProductionID];
IF OBJECT_ID(N'[dbo].[FK_Orders_PaymentMethods_PaymentMethodID]', N'F') IS NOT NULL ALTER TABLE [dbo].[Orders] DROP CONSTRAINT [FK_Orders_PaymentMethods_PaymentMethodID];
IF OBJECT_ID(N'[dbo].[FK_PartOrders_Suppliers_SupplierID]', N'F') IS NOT NULL ALTER TABLE [dbo].[PartOrders] DROP CONSTRAINT [FK_PartOrders_Suppliers_SupplierID];
IF OBJECT_ID(N'[dbo].[FK_EmployeeAbsences_Employees_EmployeeID]', N'F') IS NOT NULL ALTER TABLE [dbo].[EmployeeAbsences] DROP CONSTRAINT [FK_EmployeeAbsences_Employees_EmployeeID];
IF OBJECT_ID(N'[dbo].[FK_EmployeeStatuses_EmployeePositions_PositionID]', N'F') IS NOT NULL ALTER TABLE [dbo].[EmployeeStatuses] DROP CONSTRAINT [FK_EmployeeStatuses_EmployeePositions_PositionID];
IF OBJECT_ID(N'[dbo].[FK_PartOrders_Parts_PartID]', N'F') IS NOT NULL ALTER TABLE [dbo].[PartOrders] DROP CONSTRAINT [FK_PartOrders_Parts_PartID];
IF OBJECT_ID(N'[dbo].[FK_OrderDetails_Products_ProductID]', N'F') IS NOT NULL ALTER TABLE [dbo].[OrderDetails] DROP CONSTRAINT [FK_OrderDetails_Products_ProductID];
IF OBJECT_ID(N'[dbo].[FK_PartsStockBalances_Parts_PartID]', N'F') IS NOT NULL ALTER TABLE [dbo].[PartsStockBalances] DROP CONSTRAINT [FK_PartsStockBalances_Parts_PartID];
IF OBJECT_ID(N'[dbo].[FK_EmployeeSchedules_WorkCalendar_WorkDate]', N'F') IS NOT NULL ALTER TABLE [dbo].[EmployeeSchedules] DROP CONSTRAINT [FK_EmployeeSchedules_WorkCalendar_WorkDate];
IF OBJECT_ID(N'[dbo].[FK_ProductStockBalances_Orders_OrderID]', N'F') IS NOT NULL ALTER TABLE [dbo].[ProductStockBalances] DROP CONSTRAINT [FK_ProductStockBalances_Orders_OrderID];
IF OBJECT_ID(N'[dbo].[FK_ProductionOrderStatuses_ProductionOrderStatusTypes_StatusID]', N'F') IS NOT NULL ALTER TABLE [dbo].[ProductionOrderStatuses] DROP CONSTRAINT [FK_ProductionOrderStatuses_ProductionOrderStatusTypes_StatusID];
IF OBJECT_ID(N'[dbo].[FK_OrderDetails_Orders_OrderID]', N'F') IS NOT NULL ALTER TABLE [dbo].[OrderDetails] DROP CONSTRAINT [FK_OrderDetails_Orders_OrderID];
IF OBJECT_ID(N'[dbo].[FK_ProductCategoryVatRates_ProductCategories_CategoryID]', N'F') IS NOT NULL ALTER TABLE [dbo].[ProductCategoryVatRates] DROP CONSTRAINT [FK_ProductCategoryVatRates_ProductCategories_CategoryID];
IF OBJECT_ID(N'[dbo].[FK_EmployeeSchedules_ProductionOrders_ProductionOrderID]', N'F') IS NOT NULL ALTER TABLE [dbo].[EmployeeSchedules] DROP CONSTRAINT [FK_EmployeeSchedules_ProductionOrders_ProductionOrderID];
IF OBJECT_ID(N'[dbo].[FK_Customers_Cities_CityID]', N'F') IS NOT NULL ALTER TABLE [dbo].[Customers] DROP CONSTRAINT [FK_Customers_Cities_CityID];
IF OBJECT_ID(N'[dbo].[FK_ProductionOrderStatuses_ProductionOrders_ProductionOrderID]', N'F') IS NOT NULL ALTER TABLE [dbo].[ProductionOrderStatuses] DROP CONSTRAINT [FK_ProductionOrderStatuses_ProductionOrders_ProductionOrderID];
IF OBJECT_ID(N'[dbo].[FK_OrderStatuses_OrderStatusTypes_StatusID]', N'F') IS NOT NULL ALTER TABLE [dbo].[OrderStatuses] DROP CONSTRAINT [FK_OrderStatuses_OrderStatusTypes_StatusID];
IF OBJECT_ID(N'[dbo].[FK_ProductStockBalances_Products_ProductID]', N'F') IS NOT NULL ALTER TABLE [dbo].[ProductStockBalances] DROP CONSTRAINT [FK_ProductStockBalances_Products_ProductID];
IF OBJECT_ID(N'[dbo].[FK_EmployeeStatuses_Employees_EmployeeID]', N'F') IS NOT NULL ALTER TABLE [dbo].[EmployeeStatuses] DROP CONSTRAINT [FK_EmployeeStatuses_Employees_EmployeeID];
IF OBJECT_ID(N'[dbo].[FK_Cities_Countries_CountryID]', N'F') IS NOT NULL ALTER TABLE [dbo].[Cities] DROP CONSTRAINT [FK_Cities_Countries_CountryID];
IF OBJECT_ID(N'[dbo].[FK_EmployeeSchedules_Employees_EmployeeID]', N'F') IS NOT NULL ALTER TABLE [dbo].[EmployeeSchedules] DROP CONSTRAINT [FK_EmployeeSchedules_Employees_EmployeeID];
DROP TABLE IF EXISTS [dbo].[AbsenceTypes];
DROP TABLE IF EXISTS [dbo].[Cities];
DROP TABLE IF EXISTS [dbo].[Companies];
DROP TABLE IF EXISTS [dbo].[Countries];
DROP TABLE IF EXISTS [dbo].[Customers];
DROP TABLE IF EXISTS [dbo].[EmployeeAbsences];
DROP TABLE IF EXISTS [dbo].[EmployeePositions];
DROP TABLE IF EXISTS [dbo].[Employees];
DROP TABLE IF EXISTS [dbo].[EmployeeSchedules];
DROP TABLE IF EXISTS [dbo].[EmployeeStatuses];
DROP TABLE IF EXISTS [dbo].[Individuals];
DROP TABLE IF EXISTS [dbo].[OrderDetails];
DROP TABLE IF EXISTS [dbo].[Orders];
DROP TABLE IF EXISTS [dbo].[OrderStatuses];
DROP TABLE IF EXISTS [dbo].[OrderStatusTypes];
DROP TABLE IF EXISTS [dbo].[PartCategories];
DROP TABLE IF EXISTS [dbo].[PartOrders];
DROP TABLE IF EXISTS [dbo].[Parts];
DROP TABLE IF EXISTS [dbo].[PartsStockBalances];
DROP TABLE IF EXISTS [dbo].[PartSupplies];
DROP TABLE IF EXISTS [dbo].[PartUnits];
DROP TABLE IF EXISTS [dbo].[PaymentMethods];
DROP TABLE IF EXISTS [dbo].[ProductCategories];
DROP TABLE IF EXISTS [dbo].[ProductCategoryVatRates];
DROP TABLE IF EXISTS [dbo].[ProductDetails];
DROP TABLE IF EXISTS [dbo].[ProductionAllocations];
DROP TABLE IF EXISTS [dbo].[ProductionOrders];
DROP TABLE IF EXISTS [dbo].[ProductionOrderStatuses];
DROP TABLE IF EXISTS [dbo].[ProductionOrderStatusTypes];
DROP TABLE IF EXISTS [dbo].[ProductPrices];
DROP TABLE IF EXISTS [dbo].[Products];
DROP TABLE IF EXISTS [dbo].[ProductStockBalances];
DROP TABLE IF EXISTS [dbo].[Suppliers];
DROP TABLE IF EXISTS [dbo].[WorkCalendar];

CREATE TABLE [dbo].[AbsenceTypes] (
    [AbsenceTypeID] INT IDENTITY(1,1) NOT NULL,
    [Name] NVARCHAR(50) NOT NULL,
    [PayPercent] DECIMAL(5,2) NOT NULL,
    CONSTRAINT [PK_AbsenceTypes] PRIMARY KEY CLUSTERED ([AbsenceTypeID]),
    CONSTRAINT [UQ_AbsenceTypes_Name] UNIQUE ([Name]),
    CONSTRAINT [CK_AbsenceTypes_Name] CHECK (LEN(TRIM([Name])) > 0),
    CONSTRAINT [CK_AbsenceTypes_PayPercent] CHECK ([PayPercent] >= 0 AND [PayPercent] <= 100)
);

CREATE TABLE [dbo].[Cities] (
    [CityID] INT IDENTITY(1,1) NOT NULL,
    [Name] NVARCHAR(100) NOT NULL,
    [CountryID] INT NOT NULL,
    CONSTRAINT [PK_Cities] PRIMARY KEY CLUSTERED ([CityID]),
    CONSTRAINT [CK_Cities_Name] CHECK (LEN(TRIM([Name])) > 0)
);

CREATE TABLE [dbo].[Companies] (
    [CustomerID] INT NOT NULL,
    [CompanyName] NVARCHAR(150) NOT NULL,
    [NIP] CHAR(10) NOT NULL,
    CONSTRAINT [PK_Companies] PRIMARY KEY CLUSTERED ([CustomerID]),
    CONSTRAINT [UQ_Companies_NIP] UNIQUE ([NIP]),
    CONSTRAINT [CK_Companies_Name] CHECK (LEN(TRIM([CompanyName])) > 0),
    CONSTRAINT [CK_Companies_NIP] CHECK ([NIP] NOT LIKE '%[^0-9]%')
);

CREATE TABLE [dbo].[Countries] (
    [CountryID] INT IDENTITY(1,1) NOT NULL,
    [Name] NVARCHAR(100) NOT NULL,
    CONSTRAINT [PK_Countries] PRIMARY KEY CLUSTERED ([CountryID]),
    CONSTRAINT [UQ_Countries_Name] UNIQUE ([Name]),
    CONSTRAINT [CK_Countries_Name] CHECK (LEN(TRIM([Name])) > 0)
);

CREATE TABLE [dbo].[Customers] (
    [CustomerID] INT IDENTITY(1,1) NOT NULL,
    [Email] NVARCHAR(255) NOT NULL,
    [Phone] NVARCHAR(20) NOT NULL,
    [Address] NVARCHAR(200) NOT NULL,
    [CityID] INT NOT NULL,
    [PostalCode] NVARCHAR(10) NOT NULL,
    CONSTRAINT [PK_Customers] PRIMARY KEY CLUSTERED ([CustomerID]),
    CONSTRAINT [UQ_Customers_Email] UNIQUE ([Email]),
    CONSTRAINT [UQ_Customers_Phone] UNIQUE ([Phone]),
    CONSTRAINT [CK_Customers_Email] CHECK (LEN(TRIM([Email])) > 0),
    CONSTRAINT [CK_Customers_Email_Contains_At] CHECK (Email like '%_@_%._%' AND email NOT LIKE '% %'),
    CONSTRAINT [CK_Customers_Phone] CHECK (LEN([Phone]) BETWEEN 8 AND 16 AND [Phone] LIKE '+%' AND SUBSTRING([Phone], 2, LEN([Phone])) NOT LIKE '%[^0-9]%' AND LEN(TRIM([Phone])) > 1)
);

CREATE TABLE [dbo].[EmployeeAbsences] (
    [AbsenceID] INT IDENTITY(1,1) NOT NULL,
    [EmployeeID] INT NOT NULL,
    [AbsenceTypeID] INT NOT NULL,
    [DateFrom] DATE NOT NULL,
    [DateTo] DATE NULL,
    [Note] NVARCHAR(255) NULL,
    CONSTRAINT [PK_EmployeeAbsences] PRIMARY KEY CLUSTERED ([AbsenceID]),
    CONSTRAINT [UQ_EmployeeAbsences_EmployeeID_DateFrom] UNIQUE ([EmployeeID], [DateFrom]),
    CONSTRAINT [UQ_EmployeeAbsences_EmployeeID_DateTo] UNIQUE ([EmployeeID], [DateTo]),
    CONSTRAINT [CK_EmployeeAbscences_DateTo] CHECK ([DateTo] IS NULL OR [DateTo] >= [DateFrom])
);

CREATE TABLE [dbo].[EmployeePositions] (
    [PositionID] SMALLINT IDENTITY(1,1) NOT NULL,
    [Name] NVARCHAR(50) NOT NULL,
    [BaseSalary] MONEY NOT NULL,
    CONSTRAINT [PK_EmployeePositions] PRIMARY KEY CLUSTERED ([PositionID]),
    CONSTRAINT [UQ_EmployeePositions_Name] UNIQUE ([Name]),
    CONSTRAINT [CK_EmployeePositions_BaseSalary] CHECK ([BaseSalary] > 0),
    CONSTRAINT [CK_EmployeePositions_Name] CHECK (LEN(TRIM([Name])) > 0)
);

CREATE TABLE [dbo].[Employees] (
    [EmployeeID] INT IDENTITY(1,1) NOT NULL,
    [FirstName] NVARCHAR(50) NOT NULL,
    [LastName] NVARCHAR(50) NOT NULL,
    CONSTRAINT [PK_Employees] PRIMARY KEY CLUSTERED ([EmployeeID]),
    CONSTRAINT [CK_Employees_FirstName] CHECK (LEN(TRIM([FirstName])) > 0),
    CONSTRAINT [CK_Employees_LastName] CHECK (LEN(TRIM([LastName])) > 0)
);

CREATE TABLE [dbo].[EmployeeSchedules] (
    [EmployeeScheduleID] INT IDENTITY(1,1) NOT NULL,
    [EmployeeID] INT NOT NULL,
    [ProductionOrderID] INT NOT NULL,
    [WorkDate] DATE NOT NULL,
    [Hours] DECIMAL(4,2) NOT NULL,
    CONSTRAINT [PK_EmployeeSchedules] PRIMARY KEY CLUSTERED ([EmployeeScheduleID]),
    CONSTRAINT [UQ_EmployeeSchedules_Employee_Order_Date] UNIQUE ([EmployeeID], [ProductionOrderID], [WorkDate]),
    CONSTRAINT [CK_EmployeeSchedules_Hours] CHECK ([Hours] > 0 AND [Hours] <= 24)
);

CREATE TABLE [dbo].[EmployeeStatuses] (
    [EmployeeID] INT NOT NULL,
    [PositionID] SMALLINT NOT NULL,
    [Salary] MONEY NOT NULL,
    [ValidFrom] DATETIME2 NOT NULL CONSTRAINT [DF_EmployeeStatuses_ValidFrom] DEFAULT (SYSDATETIME()),
    [ValidTo] DATETIME2 NULL,
    [IsActive] BIT NOT NULL CONSTRAINT [DF_EmployeeStatuses_IsActive] DEFAULT (1),
    CONSTRAINT [PK_EmployeeStatuses] PRIMARY KEY CLUSTERED ([EmployeeID], [ValidFrom]),
    CONSTRAINT [UQ_EmployeeStatuses_EmployeeID_ValidTo] UNIQUE ([EmployeeID], [ValidTo]),
    CONSTRAINT [CK_EmployeeStatuses_Salary] CHECK ([Salary] > 0),
    CONSTRAINT [CK_EmployeeStatuses_Dates] CHECK ([ValidTo] IS NULL OR [ValidTo] > [ValidFrom])
);

CREATE TABLE [dbo].[Individuals] (
    [CustomerID] INT NOT NULL,
    [FirstName] NVARCHAR(50) NOT NULL,
    [LastName] NVARCHAR(50) NOT NULL,
    CONSTRAINT [PK_Individuals] PRIMARY KEY CLUSTERED ([CustomerID]),
    CONSTRAINT [CK_Individuals_FirstName] CHECK (LEN(TRIM([FirstName])) > 0),
    CONSTRAINT [CK_Individuals_LastName] CHECK (LEN(TRIM([LastName])) > 0)
);

CREATE TABLE [dbo].[OrderDetails] (
    [OrderID] INT NOT NULL,
    [ProductID] INT NOT NULL,
    [Quantity] INT NOT NULL,
    CONSTRAINT [PK_OrderDetails] PRIMARY KEY CLUSTERED ([OrderID], [ProductID]),
    CONSTRAINT [CK_OrderDetails_Quantity] CHECK ([Quantity] > 0)
);

CREATE TABLE [dbo].[Orders] (
    [OrderID] INT IDENTITY(1,1) NOT NULL,
    [CustomerID] INT NOT NULL,
    [EmployeeID] INT NOT NULL,
    [OrderDate] DATETIME2 NOT NULL CONSTRAINT [DF_Orders_OrderDate] DEFAULT (SYSDATETIME()),
    [RequiredDate] DATE NOT NULL,
    [Discount] DECIMAL(5,2) NOT NULL CONSTRAINT [DF_Orders_Discount] DEFAULT (0),
    [PaymentDate] DATETIME2 NULL,
    [PaymentMethodID] INT NULL,
    CONSTRAINT [PK_Orders] PRIMARY KEY CLUSTERED ([OrderID]),
    CONSTRAINT [CK_Orders_RequiredDate] CHECK ([RequiredDate] >= CAST([OrderDate] AS DATE)),
    CONSTRAINT [CK_Orders_Discount] CHECK ([Discount] >= 0 AND [Discount] < 100),
    CONSTRAINT [CK_Orders_PaymentDate] CHECK ([PaymentDate] >= [OrderDate])
);

CREATE TABLE [dbo].[OrderStatuses] (
    [OrderID] INT NOT NULL,
    [StatusID] TINYINT NOT NULL,
    [ValidFrom] DATETIME2 NOT NULL,
    [ValidTo] DATETIME2 NULL,
    CONSTRAINT [PK_OrderStatuses] PRIMARY KEY CLUSTERED ([OrderID], [ValidFrom]),
    CONSTRAINT [UQ_OrderStatuses_OrderID_ValidTo] UNIQUE ([OrderID], [ValidTo]),
    CONSTRAINT [CK_OrderStatuses_Dates] CHECK ([ValidTo] IS NULL OR [ValidTo] > [ValidFrom])
);

CREATE TABLE [dbo].[OrderStatusTypes] (
    [StatusID] TINYINT NOT NULL,
    [Name] NVARCHAR(30) NOT NULL,
    [SortOrder] TINYINT NOT NULL,
    CONSTRAINT [PK_OrderStatusTypes] PRIMARY KEY CLUSTERED ([StatusID]),
    CONSTRAINT [UQ_OrderStatusTypes_Name] UNIQUE ([Name]),
    CONSTRAINT [UQ_OrderStatusTypes_SortOrder] UNIQUE ([SortOrder]),
    CONSTRAINT [CK_OrderStatusTypes_Name] CHECK (LEN(TRIM([Name])) > 0),
    CONSTRAINT [CK_OrderStatusTypes_SortOrder] CHECK ([SortOrder] > 0)
);

CREATE TABLE [dbo].[PartCategories] (
    [CategoryID] INT IDENTITY(1,1) NOT NULL,
    [Name] NVARCHAR(100) NOT NULL,
    CONSTRAINT [PK_PartCategories] PRIMARY KEY CLUSTERED ([CategoryID]),
    CONSTRAINT [UQ_PartCategories_Name] UNIQUE ([Name]),
    CONSTRAINT [CK_PartCategories_Name] CHECK (LEN(TRIM([Name])) > 0)
);

CREATE TABLE [dbo].[PartOrders] (
    [PartOrderID] INT IDENTITY(1,1) NOT NULL,
    [PartID] INT NOT NULL,
    [SupplierID] INT NOT NULL,
    [OrderDate] DATETIME2 NOT NULL CONSTRAINT [DF_PartOrders_OrderDate] DEFAULT (SYSGETDATE()),
    CONSTRAINT [PK_PartOrders] PRIMARY KEY CLUSTERED ([PartOrderID]),
    CONSTRAINT [CK_OrderDate] CHECK ([OrderDate] <= CAST(GETDATE() AS DATE))
);

CREATE TABLE [dbo].[Parts] (
    [PartID] INT IDENTITY(1,1) NOT NULL,
    [Name] NVARCHAR(100) NOT NULL,
    [UnitID] INT NOT NULL,
    [CategoryID] INT NOT NULL,
    CONSTRAINT [PK_Parts] PRIMARY KEY CLUSTERED ([PartID]),
    CONSTRAINT [UQ_Parts_Name] UNIQUE ([Name]),
    CONSTRAINT [CK_Parts_Name] CHECK (LEN(TRIM([Name])) > 0)
);

CREATE TABLE [dbo].[PartsStockBalances] (
    [PartID] INT NOT NULL,
    [ChangeTimestamp] DATETIME2 NOT NULL CONSTRAINT [DF_PartsStockBalances_ChangeTimestamp] DEFAULT (SYSDATETIME()),
    [UnitsBalance] DECIMAL(10,3) NOT NULL,
    [UnitsInStock] DECIMAL(10,3) NOT NULL,
    [PartOrderID] INT NULL CONSTRAINT [DF_PartsStockBalances_PartOrderID] DEFAULT (NULL),
    [ProductionID] INT NULL CONSTRAINT [DF_PartsStockBalances_ProductionID] DEFAULT (NULL),
    CONSTRAINT [PK_PartsStockBalances] PRIMARY KEY CLUSTERED ([PartID], [ChangeTimestamp]),
    CONSTRAINT [UQ_PartsStockBalances] UNIQUE ([PartID], [ChangeTimestamp]),
    CONSTRAINT [CK_UnitsInStock] CHECK ([UnitsInStock] >= 0),
    CONSTRAINT [CK_BalanceSource] CHECK (([PartOrderID] IS NULL AND [ProductionID] IS NOT NULL) OR ( [PartOrderID] IS NOT NULL AND [ProductionID] IS NULL))
);

CREATE TABLE [dbo].[PartSupplies] (
    [PartID] INT NOT NULL,
    [SupplierID] INT NOT NULL,
    [ValidFrom] DATETIME2 NOT NULL CONSTRAINT [DF_PartSupplies_ValidFrom] DEFAULT (SYSDATETIME()),
    [ValidTo] DATETIME2 NULL CONSTRAINT [DF_PartSupplies_ValidTo] DEFAULT (NULL),
    [UnitPrice] MONEY NOT NULL,
    [WaitingTime] INT NOT NULL,
    CONSTRAINT [PK_PartSupplies] PRIMARY KEY CLUSTERED ([PartID], [SupplierID], [ValidFrom]),
    CONSTRAINT [UQ_PartSupplies] UNIQUE ([PartID], [SupplierID], [ValidTo]),
    CONSTRAINT [CK_PartSupplies_ValidDateRange] CHECK ([ValidTo] > [ValidFrom] OR [ValidTo] IS NULL),
    CONSTRAINT [CK_PartSupplies_UnitPrice] CHECK ([UnitPrice] > 0)
);

CREATE TABLE [dbo].[PartUnits] (
    [UnitID] INT IDENTITY(1,1) NOT NULL,
    [UnitName] NVARCHAR(20) NOT NULL,
    CONSTRAINT [PK_PartUnits] PRIMARY KEY CLUSTERED ([UnitID]),
    CONSTRAINT [UQ_PartUnits_UnitName] UNIQUE ([UnitName]),
    CONSTRAINT [CK_PartUnits_UnitName] CHECK (LEN(TRIM([UnitName])) > 0)
);

CREATE TABLE [dbo].[PaymentMethods] (
    [PaymentMethodID] INT IDENTITY(1,1) NOT NULL,
    [Name] NVARCHAR(50) NOT NULL,
    [IsActive] BIT NOT NULL CONSTRAINT [DF_PaymentMethods_IsActive] DEFAULT (1),
    CONSTRAINT [PK_PaymentMethods] PRIMARY KEY CLUSTERED ([PaymentMethodID]),
    CONSTRAINT [UQ_PaymentMethods_Name] UNIQUE ([Name]),
    CONSTRAINT [CK_PaymentMethods_Name] CHECK (LEN(TRIM([Name])) > 0)
);

CREATE TABLE [dbo].[ProductCategories] (
    [CategoryID] INT IDENTITY(1,1) NOT NULL,
    [Name] NVARCHAR(50) NOT NULL,
    CONSTRAINT [PK_ProductCategories] PRIMARY KEY CLUSTERED ([CategoryID]),
    CONSTRAINT [UQ_ProductCategories_Name] UNIQUE ([Name]),
    CONSTRAINT [CK_ProductCategories_Name] CHECK (LEN(TRIM([Name])) > 0)
);

CREATE TABLE [dbo].[ProductCategoryVatRates] (
    [CategoryID] INT NOT NULL,
    [ValidFrom] DATETIME2 NOT NULL CONSTRAINT [DF_ProductCategoryVatRates_ValidFrom] DEFAULT (SYSDATETIME()),
    [ValidTo] DATETIME2 NULL,
    [VatRate] DECIMAL(4,2) NOT NULL,
    CONSTRAINT [PK_ProductCategoryVatRates] PRIMARY KEY CLUSTERED ([CategoryID], [ValidFrom]),
    CONSTRAINT [UQ_ProductCategoryVatRates_CategoryID_ValidTo] UNIQUE ([CategoryID], [ValidTo]),
    CONSTRAINT [CK_ProductCategoryVatRates_VatRate] CHECK ([VatRate] >= 0 AND [VatRate] < 100),
    CONSTRAINT [CK_ProductCategoryVatRates_Dates] CHECK ([ValidTo] IS NULL OR [ValidTo] > [ValidFrom])
);

CREATE TABLE [dbo].[ProductDetails] (
    [ProductID] INT NOT NULL,
    [PartID] INT NOT NULL,
    [Quantity] DECIMAL(10,3) NOT NULL,
    CONSTRAINT [PK_ProductDetails] PRIMARY KEY CLUSTERED ([ProductID], [PartID]),
    CONSTRAINT [UQ_ProductDetails] UNIQUE ([PartID], [ProductID]),
    CONSTRAINT [CK_ProductDetails_Quantity] CHECK ([Quantity] > 0)
);

CREATE TABLE [dbo].[ProductionAllocations] (
    [ProductionOrderID] INT NOT NULL,
    [OrderID] INT NOT NULL,
    [ProductID] INT NOT NULL,
    [AllocatedQuantity] INT NOT NULL,
    CONSTRAINT [PK_ProductionAllocations] PRIMARY KEY CLUSTERED ([ProductionOrderID], [OrderID]),
    CONSTRAINT [CK_ProductionAllocations_AllocatedQuantity] CHECK ([AllocatedQuantity] > 0)
);

CREATE TABLE [dbo].[ProductionOrders] (
    [ProductionOrderID] INT IDENTITY(1,1) NOT NULL,
    [ProductID] INT NOT NULL,
    [Quantity] INT NOT NULL,
    [PlannedStart] DATE NOT NULL,
    [PlannedEnd] DATE NOT NULL,
    [ActualStart] DATETIME2 NULL,
    [ActualEnd] DATETIME2 NULL,
    [ProducedQuantity] INT NULL,
    CONSTRAINT [PK_ProductionOrders] PRIMARY KEY CLUSTERED ([ProductionOrderID]),
    CONSTRAINT [CK_ProductionOrders_Quantity] CHECK ([Quantity] > 0),
    CONSTRAINT [CK_ProductionOrders_PlannedDates] CHECK ([PlannedEnd] >= [PlannedStart]),
    CONSTRAINT [CK_ProductionOrders_ActualDates] CHECK ([ActualEnd] IS NULL OR ([ActualStart] IS NOT NULL AND [ActualEnd] > [ActualStart])),
    CONSTRAINT [CK_ProductionOrders_ProducedQuantity] CHECK ([ProducedQuantity] IS NULL OR [ProducedQuantity] >= 0)
);

CREATE TABLE [dbo].[ProductionOrderStatuses] (
    [ProductionOrderID] INT NOT NULL,
    [StatusID] TINYINT NOT NULL,
    [ValidFrom] DATETIME2 NOT NULL CONSTRAINT [DF_ProductionOrderStatuses_ValidFrom] DEFAULT (SYSDATETIME()),
    [ValidTo] DATETIME2 NULL,
    CONSTRAINT [PK_ProductionOrderStatuses] PRIMARY KEY CLUSTERED ([ProductionOrderID], [ValidFrom]),
    CONSTRAINT [UQ_ProductionOrderStatuses_ProductionOrderID_ValidTo] UNIQUE ([ProductionOrderID], [ValidTo]),
    CONSTRAINT [CK_ProductionOrderStatuses_Dates] CHECK ([ValidTo] IS NULL OR [ValidTo] > [ValidFrom])
);

CREATE TABLE [dbo].[ProductionOrderStatusTypes] (
    [StatusID] TINYINT NOT NULL,
    [Name] NVARCHAR(30) NOT NULL,
    [SortOrder] TINYINT NOT NULL,
    CONSTRAINT [PK_ProductionOrderStatusTypes] PRIMARY KEY CLUSTERED ([StatusID]),
    CONSTRAINT [UQ_ProductionOrderStatusTypes_Name] UNIQUE ([Name]),
    CONSTRAINT [UQ_ProductionOrderStatusTypes_SortOrder] UNIQUE ([SortOrder]),
    CONSTRAINT [CK_ProductionOrderStatusTypes_Name] CHECK (LEN(TRIM([Name])) > 0),
    CONSTRAINT [CK_ProductionOrderStatusTypes_SortOrder] CHECK ([SortOrder] > 0)
);

CREATE TABLE [dbo].[ProductPrices] (
    [ProductID] INT NOT NULL,
    [ValidFrom] DATETIME2 NOT NULL CONSTRAINT [DF_ProductPrices_ValidFrom] DEFAULT (SYSDATETIME()),
    [ValidTo] DATETIME2 NULL CONSTRAINT [DF_ProductPrices_ValidTo] DEFAULT (NULL),
    [UnitPrice] MONEY NOT NULL,
    CONSTRAINT [PK_ProductPrices] PRIMARY KEY CLUSTERED ([ProductID], [ValidFrom]),
    CONSTRAINT [UQ_ProductPrices] UNIQUE ([ProductID], [ValidTo]),
    CONSTRAINT [CK_ProductPrices_ValidDateRange] CHECK ([ValidTo] > [ValidFrom] OR [ValidTo] IS NULL),
    CONSTRAINT [CK_ProductPrices_UnitPrice] CHECK ([UnitPrice] > 0)
);

CREATE TABLE [dbo].[Products] (
    [ProductID] INT IDENTITY(1,1) NOT NULL,
    [CategoryID] INT NOT NULL,
    [Name] NVARCHAR(100) NOT NULL,
    [ProductionHours] DECIMAL(6,2) NOT NULL,
    CONSTRAINT [PK_Products] PRIMARY KEY CLUSTERED ([ProductID]),
    CONSTRAINT [CK_Products_ProductionHours] CHECK ([ProductionHours] > 0),
    CONSTRAINT [CK_Products_Name] CHECK (LEN(TRIM([Name])) > 0)
);

CREATE TABLE [dbo].[ProductStockBalances] (
    [ProductID] INT NOT NULL,
    [ChangeTimestamp] DATETIME2 NOT NULL CONSTRAINT [DF_ProductStockBalances_ChangeTimestamp] DEFAULT (SYSDATETIME()),
    [UnitsBalance] DECIMAL(18,2) NOT NULL,
    [UnitsInStock] DECIMAL(18,2) NOT NULL,
    [OrderID] INT NULL CONSTRAINT [DF_ProductStockBalances_OrderID] DEFAULT (NULL),
    [ProductionID] INT NULL CONSTRAINT [DF_ProductStockBalances_ProductionID] DEFAULT (NULL),
    CONSTRAINT [PK_ProductStockBalances] PRIMARY KEY CLUSTERED ([ProductID], [ChangeTimestamp]),
    CONSTRAINT [UQ_ProductStockBalances] UNIQUE ([ProductID], [ChangeTimestamp]),
    CONSTRAINT [CK_ProductStockBalance_UnitsInStock] CHECK ([UnitsInStock] >= 0),
    CONSTRAINT [CK_ProductStockBalance_BalanceSource] CHECK (([OrderID] IS NULL AND [ProductionID] IS NOT NULL) OR ( [OrderID] IS NOT NULL AND [ProductionID] IS NULL))
);

CREATE TABLE [dbo].[Suppliers] (
    [SupplierID] INT IDENTITY(1,1) NOT NULL,
    [CompanyName] NVARCHAR(150) NOT NULL,
    [NIP] CHAR(10) NOT NULL,
    [Phone] NVARCHAR(20) NULL CONSTRAINT [DF_Suppliers_Phone] DEFAULT (NULL),
    CONSTRAINT [PK_Suppliers] PRIMARY KEY CLUSTERED ([SupplierID]),
    CONSTRAINT [UQ_Suppliers_CompanyName] UNIQUE ([CompanyName]),
    CONSTRAINT [UQ_Suppliers_NIP] UNIQUE ([NIP]),
    CONSTRAINT [CK_Suppliers_CompanyName] CHECK (LEN(TRIM([CompanyName])) > 0),
    CONSTRAINT [CK_Suppliers_Phone] CHECK (LEN([Phone]) BETWEEN 8 AND 16 AND [Phone] LIKE '+%' AND SUBSTRING([Phone], 2, LEN([Phone])) NOT LIKE '%[^0-9]%' AND LEN(TRIM([Phone])) > 1),
    CONSTRAINT [CK_Suppliers_NIP] CHECK ([NIP] NOT LIKE '%[^0-9]%')
);

CREATE TABLE [dbo].[WorkCalendar] (
    [WorkDate] DATE NOT NULL,
    [IsWorkingDay] BIT NOT NULL CONSTRAINT [DF_WorkCalendar_IsWorkingDay] DEFAULT (1),
    [ShiftHours] DECIMAL(4,2) NOT NULL CONSTRAINT [DF_WorkCalendar_ShiftHours] DEFAULT (8),
    [WeekNr] TINYINT NOT NULL,
    [Quarter] TINYINT NOT NULL,
    [Note] NVARCHAR(100) NULL,
    CONSTRAINT [PK_WorkCalendar] PRIMARY KEY CLUSTERED ([WorkDate]),
    CONSTRAINT [CK_WorkCalendar_Quarter] CHECK ([Quarter] BETWEEN 1 AND 4),
    CONSTRAINT [CK_WorkCalendar_WeekNr] CHECK ([WeekNr] BETWEEN 1 AND 53),
    CONSTRAINT [CK_WorkCalendar_ShiftHours] CHECK (([IsWorkingDay] = 1 AND [ShiftHours] > 0 AND [ShiftHours] <= 24) OR ([IsWorkingDay] = 0 AND [ShiftHours] = 0))
);

ALTER TABLE [dbo].[Companies] ADD CONSTRAINT [FK_Companies_Customers_CustomerID]
    FOREIGN KEY ([CustomerID]) REFERENCES [dbo].[Customers] ([CustomerID])
    ON DELETE CASCADE;
ALTER TABLE [dbo].[Individuals] ADD CONSTRAINT [FK_Individuals_Customers_CustomerID]
    FOREIGN KEY ([CustomerID]) REFERENCES [dbo].[Customers] ([CustomerID])
    ON DELETE CASCADE;
ALTER TABLE [dbo].[Orders] ADD CONSTRAINT [FK_Orders_Customers_CustomerID]
    FOREIGN KEY ([CustomerID]) REFERENCES [dbo].[Customers] ([CustomerID]);
ALTER TABLE [dbo].[Orders] ADD CONSTRAINT [FK_Orders_Employees_EmployeeID]
    FOREIGN KEY ([EmployeeID]) REFERENCES [dbo].[Employees] ([EmployeeID]);
ALTER TABLE [dbo].[Products] ADD CONSTRAINT [FK_Products_ProductCategories_CategoryID]
    FOREIGN KEY ([CategoryID]) REFERENCES [dbo].[ProductCategories] ([CategoryID])
    ON UPDATE CASCADE;
ALTER TABLE [dbo].[ProductDetails] ADD CONSTRAINT [FK_ProductDetails_Products_ProductID]
    FOREIGN KEY ([ProductID]) REFERENCES [dbo].[Products] ([ProductID])
    ON DELETE CASCADE;
ALTER TABLE [dbo].[ProductDetails] ADD CONSTRAINT [FK_ProductDetails_Parts_PartID]
    FOREIGN KEY ([PartID]) REFERENCES [dbo].[Parts] ([PartID])
    ON DELETE CASCADE
    ON UPDATE CASCADE;
ALTER TABLE [dbo].[ProductPrices] ADD CONSTRAINT [FK_ProductPrices_Products_ProductID]
    FOREIGN KEY ([ProductID]) REFERENCES [dbo].[Products] ([ProductID])
    ON DELETE CASCADE
    ON UPDATE CASCADE;
ALTER TABLE [dbo].[PartSupplies] ADD CONSTRAINT [FK_PartSupplies_Parts_PartID]
    FOREIGN KEY ([PartID]) REFERENCES [dbo].[Parts] ([PartID])
    ON DELETE CASCADE
    ON UPDATE CASCADE;
ALTER TABLE [dbo].[PartSupplies] ADD CONSTRAINT [FK_PartSupplies_Suppliers_SupplierID]
    FOREIGN KEY ([SupplierID]) REFERENCES [dbo].[Suppliers] ([SupplierID])
    ON DELETE CASCADE
    ON UPDATE CASCADE;
ALTER TABLE [dbo].[ProductionOrders] ADD CONSTRAINT [FK_ProductionOrders_Products_ProductID]
    FOREIGN KEY ([ProductID]) REFERENCES [dbo].[Products] ([ProductID]);
ALTER TABLE [dbo].[ProductionAllocations] ADD CONSTRAINT [FK_ProductionAllocations_ProductionOrders_ProductionOrderID]
    FOREIGN KEY ([ProductionOrderID]) REFERENCES [dbo].[ProductionOrders] ([ProductionOrderID]);
ALTER TABLE [dbo].[ProductionAllocations] ADD CONSTRAINT [FK_ProductionAllocations_Orders_OrderID]
    FOREIGN KEY ([OrderID]) REFERENCES [dbo].[Orders] ([OrderID]);
ALTER TABLE [dbo].[ProductionAllocations] ADD CONSTRAINT [FK_ProductionAllocations_Products_ProductID]
    FOREIGN KEY ([ProductID]) REFERENCES [dbo].[Products] ([ProductID]);
ALTER TABLE [dbo].[Parts] ADD CONSTRAINT [FK_Parts_PartCategories_CategoryID]
    FOREIGN KEY ([CategoryID]) REFERENCES [dbo].[PartCategories] ([CategoryID])
    ON DELETE CASCADE
    ON UPDATE CASCADE;
ALTER TABLE [dbo].[ProductStockBalances] ADD CONSTRAINT [FK_ProductStockBalances_ProductionOrders_ProductionID]
    FOREIGN KEY ([ProductionID]) REFERENCES [dbo].[ProductionOrders] ([ProductionOrderID])
    ON DELETE SET NULL
    ON UPDATE CASCADE;
ALTER TABLE [dbo].[OrderStatuses] ADD CONSTRAINT [FK_OrderStatuses_Orders_OrderID]
    FOREIGN KEY ([OrderID]) REFERENCES [dbo].[Orders] ([OrderID]);
ALTER TABLE [dbo].[Parts] ADD CONSTRAINT [FK_Parts_PartUnits_UnitID]
    FOREIGN KEY ([UnitID]) REFERENCES [dbo].[PartUnits] ([UnitID])
    ON DELETE CASCADE
    ON UPDATE CASCADE;
ALTER TABLE [dbo].[PartsStockBalances] ADD CONSTRAINT [FK_PartsStockBalances_PartOrders_PartOrderID]
    FOREIGN KEY ([PartOrderID]) REFERENCES [dbo].[PartOrders] ([PartOrderID])
    ON DELETE CASCADE
    ON UPDATE CASCADE;
ALTER TABLE [dbo].[EmployeeAbsences] ADD CONSTRAINT [FK_EmployeeAbsences_AbsenceTypes_AbsenceTypeID]
    FOREIGN KEY ([AbsenceTypeID]) REFERENCES [dbo].[AbsenceTypes] ([AbsenceTypeID]);
ALTER TABLE [dbo].[PartsStockBalances] ADD CONSTRAINT [FK_PartsStockBalances_ProductionOrders_ProductionID]
    FOREIGN KEY ([ProductionID]) REFERENCES [dbo].[ProductionOrders] ([ProductionOrderID])
    ON DELETE SET NULL
    ON UPDATE CASCADE;
ALTER TABLE [dbo].[Orders] ADD CONSTRAINT [FK_Orders_PaymentMethods_PaymentMethodID]
    FOREIGN KEY ([PaymentMethodID]) REFERENCES [dbo].[PaymentMethods] ([PaymentMethodID]);
ALTER TABLE [dbo].[PartOrders] ADD CONSTRAINT [FK_PartOrders_Suppliers_SupplierID]
    FOREIGN KEY ([SupplierID]) REFERENCES [dbo].[Suppliers] ([SupplierID])
    ON DELETE CASCADE
    ON UPDATE CASCADE;
ALTER TABLE [dbo].[EmployeeAbsences] ADD CONSTRAINT [FK_EmployeeAbsences_Employees_EmployeeID]
    FOREIGN KEY ([EmployeeID]) REFERENCES [dbo].[Employees] ([EmployeeID]);
ALTER TABLE [dbo].[EmployeeStatuses] ADD CONSTRAINT [FK_EmployeeStatuses_EmployeePositions_PositionID]
    FOREIGN KEY ([PositionID]) REFERENCES [dbo].[EmployeePositions] ([PositionID]);
ALTER TABLE [dbo].[PartOrders] ADD CONSTRAINT [FK_PartOrders_Parts_PartID]
    FOREIGN KEY ([PartID]) REFERENCES [dbo].[Parts] ([PartID]);
ALTER TABLE [dbo].[OrderDetails] ADD CONSTRAINT [FK_OrderDetails_Products_ProductID]
    FOREIGN KEY ([ProductID]) REFERENCES [dbo].[Products] ([ProductID])
    ON UPDATE CASCADE;
ALTER TABLE [dbo].[PartsStockBalances] ADD CONSTRAINT [FK_PartsStockBalances_Parts_PartID]
    FOREIGN KEY ([PartID]) REFERENCES [dbo].[Parts] ([PartID]);
ALTER TABLE [dbo].[EmployeeSchedules] ADD CONSTRAINT [FK_EmployeeSchedules_WorkCalendar_WorkDate]
    FOREIGN KEY ([WorkDate]) REFERENCES [dbo].[WorkCalendar] ([WorkDate]);
ALTER TABLE [dbo].[ProductStockBalances] ADD CONSTRAINT [FK_ProductStockBalances_Orders_OrderID]
    FOREIGN KEY ([OrderID]) REFERENCES [dbo].[Orders] ([OrderID])
    ON DELETE SET NULL
    ON UPDATE CASCADE;
ALTER TABLE [dbo].[ProductionOrderStatuses] ADD CONSTRAINT [FK_ProductionOrderStatuses_ProductionOrderStatusTypes_StatusID]
    FOREIGN KEY ([StatusID]) REFERENCES [dbo].[ProductionOrderStatusTypes] ([StatusID]);
ALTER TABLE [dbo].[OrderDetails] ADD CONSTRAINT [FK_OrderDetails_Orders_OrderID]
    FOREIGN KEY ([OrderID]) REFERENCES [dbo].[Orders] ([OrderID]);
ALTER TABLE [dbo].[ProductCategoryVatRates] ADD CONSTRAINT [FK_ProductCategoryVatRates_ProductCategories_CategoryID]
    FOREIGN KEY ([CategoryID]) REFERENCES [dbo].[ProductCategories] ([CategoryID]);
ALTER TABLE [dbo].[EmployeeSchedules] ADD CONSTRAINT [FK_EmployeeSchedules_ProductionOrders_ProductionOrderID]
    FOREIGN KEY ([ProductionOrderID]) REFERENCES [dbo].[ProductionOrders] ([ProductionOrderID]);
ALTER TABLE [dbo].[Customers] ADD CONSTRAINT [FK_Customers_Cities_CityID]
    FOREIGN KEY ([CityID]) REFERENCES [dbo].[Cities] ([CityID]);
ALTER TABLE [dbo].[ProductionOrderStatuses] ADD CONSTRAINT [FK_ProductionOrderStatuses_ProductionOrders_ProductionOrderID]
    FOREIGN KEY ([ProductionOrderID]) REFERENCES [dbo].[ProductionOrders] ([ProductionOrderID]);
ALTER TABLE [dbo].[OrderStatuses] ADD CONSTRAINT [FK_OrderStatuses_OrderStatusTypes_StatusID]
    FOREIGN KEY ([StatusID]) REFERENCES [dbo].[OrderStatusTypes] ([StatusID]);
ALTER TABLE [dbo].[ProductStockBalances] ADD CONSTRAINT [FK_ProductStockBalances_Products_ProductID]
    FOREIGN KEY ([ProductID]) REFERENCES [dbo].[Products] ([ProductID])
    ON DELETE CASCADE
    ON UPDATE CASCADE;
ALTER TABLE [dbo].[EmployeeStatuses] ADD CONSTRAINT [FK_EmployeeStatuses_Employees_EmployeeID]
    FOREIGN KEY ([EmployeeID]) REFERENCES [dbo].[Employees] ([EmployeeID]);
ALTER TABLE [dbo].[Cities] ADD CONSTRAINT [FK_Cities_Countries_CountryID]
    FOREIGN KEY ([CountryID]) REFERENCES [dbo].[Countries] ([CountryID]);
ALTER TABLE [dbo].[EmployeeSchedules] ADD CONSTRAINT [FK_EmployeeSchedules_Employees_EmployeeID]
    FOREIGN KEY ([EmployeeID]) REFERENCES [dbo].[Employees] ([EmployeeID]);

CREATE INDEX [IX_Orders_CustomerID] ON [dbo].[Orders] ([CustomerID]);
CREATE INDEX [IX_Orders_EmployeeID] ON [dbo].[Orders] ([EmployeeID]);
CREATE INDEX [IX_Products_CategoryID] ON [dbo].[Products] ([CategoryID]);
CREATE INDEX [IX_PartSupplies_SupplierID] ON [dbo].[PartSupplies] ([SupplierID]);
CREATE INDEX [IX_ProductionOrders_ProductID] ON [dbo].[ProductionOrders] ([ProductID]);
CREATE INDEX [IX_ProductionAllocations_OrderID] ON [dbo].[ProductionAllocations] ([OrderID]);
CREATE INDEX [IX_ProductionAllocations_ProductID] ON [dbo].[ProductionAllocations] ([ProductID]);
CREATE INDEX [IX_Parts_CategoryID] ON [dbo].[Parts] ([CategoryID]);
CREATE INDEX [IX_ProductStockBalances_ProductionID] ON [dbo].[ProductStockBalances] ([ProductionID]);
CREATE INDEX [IX_Parts_UnitID] ON [dbo].[Parts] ([UnitID]);
CREATE INDEX [IX_PartsStockBalances_PartOrderID] ON [dbo].[PartsStockBalances] ([PartOrderID]);
CREATE INDEX [IX_EmployeeAbsences_AbsenceTypeID] ON [dbo].[EmployeeAbsences] ([AbsenceTypeID]);
CREATE INDEX [IX_PartsStockBalances_ProductionID] ON [dbo].[PartsStockBalances] ([ProductionID]);
CREATE INDEX [IX_Orders_PaymentMethodID] ON [dbo].[Orders] ([PaymentMethodID]);
CREATE INDEX [IX_PartOrders_SupplierID] ON [dbo].[PartOrders] ([SupplierID]);
CREATE INDEX [IX_EmployeeStatuses_PositionID] ON [dbo].[EmployeeStatuses] ([PositionID]);
CREATE INDEX [IX_PartOrders_PartID] ON [dbo].[PartOrders] ([PartID]);
CREATE INDEX [IX_OrderDetails_ProductID] ON [dbo].[OrderDetails] ([ProductID]);
CREATE INDEX [IX_EmployeeSchedules_WorkDate] ON [dbo].[EmployeeSchedules] ([WorkDate]);
CREATE INDEX [IX_ProductStockBalances_OrderID] ON [dbo].[ProductStockBalances] ([OrderID]);
CREATE INDEX [IX_ProductionOrderStatuses_StatusID] ON [dbo].[ProductionOrderStatuses] ([StatusID]);
CREATE INDEX [IX_EmployeeSchedules_ProductionOrderID] ON [dbo].[EmployeeSchedules] ([ProductionOrderID]);
CREATE INDEX [IX_Customers_CityID] ON [dbo].[Customers] ([CityID]);
CREATE INDEX [IX_OrderStatuses_StatusID] ON [dbo].[OrderStatuses] ([StatusID]);
CREATE INDEX [IX_Cities_CountryID] ON [dbo].[Cities] ([CountryID]);

COMMIT TRANSACTION;
