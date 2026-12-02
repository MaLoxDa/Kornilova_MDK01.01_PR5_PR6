USE [РазработкаПО];
GO

CREATE TABLE Position (
    PositionID      INT PRIMARY KEY IDENTITY(1,1),
    Name            NVARCHAR(100) NOT NULL,
    CONSTRAINT UQ_Position_Name UNIQUE (Name)
);

CREATE TABLE Role (
    RoleID          INT PRIMARY KEY IDENTITY(1,1),
    Name            NVARCHAR(50) NOT NULL,
    Description     NVARCHAR(200),
    CONSTRAINT UQ_Role_Name UNIQUE (Name)
);

CREATE TABLE Client (
    ClientID        INT PRIMARY KEY IDENTITY(1,1),
    Name            NVARCHAR(200) NOT NULL,
    INN             VARCHAR(12),
    Address         NVARCHAR(300),
    Phone           VARCHAR(20),
    Email           VARCHAR(100),
    ContactPerson   NVARCHAR(200)
);

CREATE TABLE Employee (
    EmployeeID      INT PRIMARY KEY IDENTITY(1,1),
    Surname         NVARCHAR(100) NOT NULL,
    FirstName       NVARCHAR(100) NOT NULL,
    Patronymic      NVARCHAR(100),
    PositionID      INT,
    HireDate        DATE,
    Salary          DECIMAL(10,2),
    Phone           VARCHAR(20),
    Email           VARCHAR(100),
    CONSTRAINT FK_Employee_Position FOREIGN KEY (PositionID)
        REFERENCES Position(PositionID)
);

CREATE TABLE [User] (
    UserID          INT PRIMARY KEY IDENTITY(1,1),
    Login           NVARCHAR(100) NOT NULL,
    Password        NVARCHAR(64)  NOT NULL,
    RoleID          INT NOT NULL,
    EmployeeID      INT,
    CreatedDate     DATETIME CONSTRAINT DF_User_CreatedDate DEFAULT (GETDATE()),
    CONSTRAINT UQ_User_Login UNIQUE (Login),
    CONSTRAINT FK_User_Role FOREIGN KEY (RoleID)
        REFERENCES Role(RoleID),
    CONSTRAINT FK_User_Employee FOREIGN KEY (EmployeeID)
        REFERENCES Employee(EmployeeID)
);

CREATE TABLE Contract (
    ContractID      INT PRIMARY KEY IDENTITY(1,1),
    Number          NVARCHAR(50) NOT NULL,
    SignDate        DATE NOT NULL,
    EndDate         DATE,
    Amount          DECIMAL(15,2),
    ClientID        INT NOT NULL,
    CONSTRAINT FK_Contract_Client FOREIGN KEY (ClientID)
        REFERENCES Client(ClientID)
);

CREATE TABLE Project (
    ProjectID       INT PRIMARY KEY IDENTITY(1,1),
    Name            NVARCHAR(200) NOT NULL,
    StartDate       DATE,
    EndDate         DATE,
    Status          NVARCHAR(50),
    ContractID      INT NOT NULL,
    CuratorID       INT,
    CONSTRAINT FK_Project_Contract FOREIGN KEY (ContractID)
        REFERENCES Contract(ContractID),
    CONSTRAINT FK_Project_Curator FOREIGN KEY (CuratorID)
        REFERENCES Employee(EmployeeID)
);

CREATE TABLE TechnicalTask (
    TaskID          INT PRIMARY KEY IDENTITY(1,1),
    Number          NVARCHAR(50) NOT NULL,
    ApproveDate     DATE,
    Description     NVARCHAR(MAX),
    ProjectID       INT NOT NULL,
    CONSTRAINT FK_TT_Project FOREIGN KEY (ProjectID)
        REFERENCES Project(ProjectID)
);

CREATE TABLE SoftwareProduct (
    ProductID       INT PRIMARY KEY IDENTITY(1,1),
    Name            NVARCHAR(200) NOT NULL,
    Version         NVARCHAR(20),
    ReleaseDate     DATE,
    ProjectID       INT NOT NULL,
    CONSTRAINT FK_Product_Project FOREIGN KEY (ProjectID)
        REFERENCES Project(ProjectID)
);

CREATE TABLE ProjectAssignment (
    AssignmentID    INT PRIMARY KEY IDENTITY(1,1),
    EmployeeID      INT NOT NULL,
    ProjectID       INT NOT NULL,
    Role            NVARCHAR(100),
    Hours           INT,
    StartDate       DATE,
    EndDate         DATE,
    CONSTRAINT FK_PA_Employee FOREIGN KEY (EmployeeID)
        REFERENCES Employee(EmployeeID),
    CONSTRAINT FK_PA_Project FOREIGN KEY (ProjectID)
        REFERENCES Project(ProjectID)
);

CREATE TABLE Estimate (
    EstimateID      INT PRIMARY KEY IDENTITY(1,1),
    Number          NVARCHAR(50) NOT NULL,
    CreateDate      DATE,
    Amount          DECIMAL(15,2),
    ProjectID       INT NOT NULL,
    CONSTRAINT FK_Estimate_Project FOREIGN KEY (ProjectID)
        REFERENCES Project(ProjectID)
);

CREATE TABLE TaxPayment (
    PaymentID       INT PRIMARY KEY IDENTITY(1,1),
    TaxAuthority    NVARCHAR(200) NOT NULL,
    Amount          DECIMAL(15,2) NOT NULL,
    PaymentDate     DATE NOT NULL,
    Description     NVARCHAR(300)
);

CREATE TABLE Reporting (
    ReportID        INT PRIMARY KEY IDENTITY(1,1),
    StatisticsBody  NVARCHAR(200) NOT NULL,
    Period          NVARCHAR(50) NOT NULL,
    SubmitDate      DATE NOT NULL,
    Amount          DECIMAL(15,2)
);
GO

INSERT INTO Role (Name, Description) VALUES
    (N'Admin',   N'Администратор системы'),
    (N'Manager', N'Менеджер: ведёт договоры и проекты'),
    (N'User',    N'Обычный пользователь');

INSERT INTO Position (Name) VALUES
    (N'Менеджер проектов'),
    (N'Программист'),
    (N'Тестировщик'),
    (N'Системный аналитик'),
    (N'Куратор проектов');
GO
