USE [master];
GO

IF DB_ID(N'РазработкаПО') IS NOT NULL
BEGIN
    ALTER DATABASE [РазработкаПО] SET SINGLE_USER WITH ROLLBACK IMMEDIATE;
    DROP DATABASE [РазработкаПО];
END;
GO

CREATE DATABASE [РазработкаПО];
GO

USE [РазработкаПО];
GO

CREATE TABLE Role (
    RoleID          INT PRIMARY KEY IDENTITY(1,1),
    Name            NVARCHAR(50) NOT NULL,
    Description     NVARCHAR(200),
    CONSTRAINT UQ_Role_Name UNIQUE (Name)
);

CREATE TABLE Position (
    PositionID      INT PRIMARY KEY IDENTITY(1,1),
    Name            NVARCHAR(100) NOT NULL,
    CONSTRAINT UQ_Position_Name UNIQUE (Name)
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

CREATE TABLE Client (
    ClientID        INT PRIMARY KEY IDENTITY(1,1),
    Name            NVARCHAR(200) NOT NULL,
    INN             VARCHAR(12),
    Address         NVARCHAR(300),
    Phone           VARCHAR(20),
    Email           VARCHAR(100),
    ContactPerson   NVARCHAR(200)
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
    (N'User',    N'Обычный пользователь'),
    (N'Admin',   N'Администратор системы'),
    (N'Manager', N'Менеджер: ведёт договоры и проекты');
GO

INSERT INTO Position (Name) VALUES
    (N'Менеджер проектов'),
    (N'Программист'),
    (N'Тестировщик'),
    (N'Системный аналитик'),
    (N'Куратор проектов');
GO

INSERT INTO Employee (Surname, FirstName, Patronymic, PositionID, HireDate, Salary, Phone, Email) VALUES
    (N'Иванов',    N'Иван',    N'Иванович',  1, '2023-02-01', 90000.00, '89130000001', 'ivanov@company.ru'),
    (N'Петрова',   N'Мария',   N'Сергеевна', 2, '2023-05-15', 120000.00, '89130000002', 'petrova@company.ru'),
    (N'Сидоров',   N'Алексей', N'Петрович',  3, '2024-01-10', 85000.00, '89130000003', 'sidorov@company.ru'),
    (N'Кузнецова', N'Ольга',   N'Андреевна', 4, '2022-09-01', 110000.00, '89130000004', 'kuznetsova@company.ru'),
    (N'Смирнов',   N'Дмитрий', N'Олегович',  5, '2021-03-20', 130000.00, '89130000005', 'smirnov@company.ru');
GO

INSERT INTO [User] (Login, Password, RoleID, EmployeeID, CreatedDate) VALUES
    (N'Фёдор1', N'A665A45920422F9D417E4867EFDC4FB8A04A1F3FFF1FA07E998E86F7F7A27AE3', 1, NULL, GETDATE()),
    (N'admin',  N'A665A45920422F9D417E4867EFDC4FB8A04A1F3FFF1FA07E998E86F7F7A27AE3', 2, 1,    GETDATE()),
    (N'manager',N'A665A45920422F9D417E4867EFDC4FB8A04A1F3FFF1FA07E998E86F7F7A27AE3', 3, 1,    GETDATE());
GO

INSERT INTO Client (Name, INN, Address, Phone, Email, ContactPerson) VALUES
    (N'ООО "Ромашка"', N'7701234567', N'г. Москва, ул. Ленина, д. 10', '84951234567', 'info@romashka.ru',  N'Соколов Пётр Ильич'),
    (N'ООО "Вектор"',  N'7809876543', N'г. Санкт-Петербург, Невский пр., д. 25', '88127654321', 'mail@vector.ru', N'Орлова Анна Викторовна');
GO

INSERT INTO Contract (Number, SignDate, EndDate, Amount, ClientID) VALUES
    (N'Д-2024/01', '2024-01-15', '2024-12-31', 1500000.00, 1),
    (N'Д-2024/02', '2024-03-01', '2025-02-28', 2300000.00, 2);
GO

INSERT INTO Project (Name, StartDate, EndDate, Status, ContractID, CuratorID) VALUES
    (N'Система учёта заявок',   '2024-02-01', '2024-08-31', N'В работе',   1, 5),
    (N'Мобильное приложение',   '2024-03-15', '2024-11-30', N'Проектирование', 2, 5);
GO

INSERT INTO TechnicalTask (Number, ApproveDate, Description, ProjectID) VALUES
    (N'ТЗ-01', '2024-02-10', N'Разработка модуля регистрации и авторизации пользователей с разграничением ролей доступа.', 1),
    (N'ТЗ-02', '2024-03-20', N'Разработка клиентского приложения для оформления заявок.', 2);
GO

INSERT INTO SoftwareProduct (Name, Version, ReleaseDate, ProjectID) VALUES
    (N'Система учёта заявок', N'1.0', '2024-08-20', 1),
    (N'Мобильное приложение', N'0.9', NULL, 2);
GO

INSERT INTO ProjectAssignment (EmployeeID, ProjectID, Role, Hours, StartDate, EndDate) VALUES
    (2, 1, N'Программист', 480, '2024-02-01', '2024-08-31'),
    (3, 1, N'Тестировщик', 240, '2024-05-01', '2024-08-31'),
    (4, 2, N'Системный аналитик', 160, '2024-03-15', '2024-06-30'),
    (2, 2, N'Программист', 320, '2024-06-01', '2024-11-30');
GO

INSERT INTO Estimate (Number, CreateDate, Amount, ProjectID) VALUES
    (N'СМ-01', '2024-02-05', 1200000.00, 1),
    (N'СМ-02', '2024-03-18', 1900000.00, 2);
GO

INSERT INTO TaxPayment (TaxAuthority, Amount, PaymentDate, Description) VALUES
    (N'ИФНС № 10', 180000.00, '2024-04-15', N'НДФЛ за I квартал 2024'),
    (N'ИФНС № 10', 210000.00, '2024-07-15', N'НДФЛ за II квартал 2024');
GO

INSERT INTO Reporting (StatisticsBody, Period, SubmitDate, Amount) VALUES
    (N'Росстат', N'I квартал 2024', '2024-04-20', 3400000.00),
    (N'Росстат', N'II квартал 2024', '2024-07-20', 3900000.00);
GO
