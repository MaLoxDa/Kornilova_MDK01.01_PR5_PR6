USE [РазработкаПО];
GO

SET XACT_ABORT ON;
SET NOCOUNT ON;
GO

BEGIN TRANSACTION;
GO

IF OBJECT_ID(N'dbo.Position', N'U') IS NULL
BEGIN
    CREATE TABLE dbo.Position
    (
        PositionID  INT            IDENTITY(1,1) NOT NULL,
        Name        NVARCHAR(100)  NOT NULL,
        CONSTRAINT PK_Position      PRIMARY KEY (PositionID),
        CONSTRAINT UQ_Position_Name UNIQUE (Name)
    );
END;
GO

IF OBJECT_ID(N'dbo.Role', N'U') IS NULL
BEGIN
    CREATE TABLE dbo.Role
    (
        RoleID       INT           IDENTITY(1,1) NOT NULL,
        Name         NVARCHAR(50)  NOT NULL,
        Description  NVARCHAR(200) NULL,
        CONSTRAINT PK_Role      PRIMARY KEY (RoleID),
        CONSTRAINT UQ_Role_Name UNIQUE (Name)
    );
END;
GO

INSERT INTO dbo.Position (Name)
SELECT DISTINCT LTRIM(RTRIM(e.Position))
FROM   dbo.Employee e
WHERE  e.Position IS NOT NULL
  AND  LTRIM(RTRIM(e.Position)) <> ''
  AND  NOT EXISTS (SELECT 1 FROM dbo.Position p WHERE p.Name = LTRIM(RTRIM(e.Position)));
GO

INSERT INTO dbo.Role (Name)
SELECT DISTINCT LTRIM(RTRIM(u.Role))
FROM   dbo.[User] u
WHERE  u.Role IS NOT NULL
  AND  LTRIM(RTRIM(u.Role)) <> ''
  AND  NOT EXISTS (SELECT 1 FROM dbo.Role r WHERE r.Name = LTRIM(RTRIM(u.Role)));
GO

INSERT INTO dbo.Position (Name)
SELECT v.Name
FROM   (VALUES (N'Менеджер проектов'), (N'Программист'), (N'Тестировщик'),
               (N'Системный аналитик'), (N'Куратор проектов')) AS v(Name)
WHERE  NOT EXISTS (SELECT 1 FROM dbo.Position p WHERE p.Name = v.Name);
GO

INSERT INTO dbo.Role (Name, Description)
SELECT v.Name, v.Descr
FROM   (VALUES (N'Admin',   N'Администратор системы'),
               (N'Manager', N'Менеджер: ведёт договоры и проекты'),
               (N'User',    N'Обычный пользователь')) AS v(Name, Descr)
WHERE  NOT EXISTS (SELECT 1 FROM dbo.Role r WHERE r.Name = v.Name);
GO

ALTER TABLE dbo.Employee ADD
    Surname     NVARCHAR(100) NULL,
    FirstName   NVARCHAR(100) NULL,
    Patronymic  NVARCHAR(100) NULL,
    PositionID  INT           NULL;
GO

UPDATE e
SET    Surname    = PARSENAME(REPLACE(LTRIM(RTRIM(e.FullName)), ' ', '.'), 3),
       FirstName  = PARSENAME(REPLACE(LTRIM(RTRIM(e.FullName)), ' ', '.'), 2),
       Patronymic = PARSENAME(REPLACE(LTRIM(RTRIM(e.FullName)), ' ', '.'), 1)
FROM   dbo.Employee e
WHERE  e.FullName IS NOT NULL;
GO

UPDATE e
SET    Surname   = PARSENAME(REPLACE(LTRIM(RTRIM(e.FullName)), ' ', '.'), 2),
       FirstName = PARSENAME(REPLACE(LTRIM(RTRIM(e.FullName)), ' ', '.'), 1)
FROM   dbo.Employee e
WHERE  e.Surname IS NULL
  AND  e.FullName IS NOT NULL;
GO

IF EXISTS (SELECT 1 FROM dbo.Employee WHERE Surname IS NULL OR FirstName IS NULL)
BEGIN
    RAISERROR(N'Не удалось разобрать ФИО на фамилию/имя/отчество. Проверьте поле FullName.', 16, 1);
END;
GO

UPDATE e
SET    PositionID = p.PositionID
FROM   dbo.Employee e
JOIN   dbo.Position p ON p.Name = LTRIM(RTRIM(e.Position))
WHERE  e.Position IS NOT NULL;
GO

ALTER TABLE dbo.Employee ALTER COLUMN Surname   NVARCHAR(100) NOT NULL;
ALTER TABLE dbo.Employee ALTER COLUMN FirstName NVARCHAR(100) NOT NULL;
GO

ALTER TABLE dbo.Employee DROP COLUMN FullName;
ALTER TABLE dbo.Employee DROP COLUMN Position;
GO

ALTER TABLE dbo.Employee ADD CONSTRAINT FK_Employee_Position
    FOREIGN KEY (PositionID) REFERENCES dbo.Position (PositionID);
GO

ALTER TABLE dbo.[User] ADD RoleID INT NULL;
GO

UPDATE u
SET    RoleID = r.RoleID
FROM   dbo.[User] u
JOIN   dbo.Role r ON r.Name = LTRIM(RTRIM(u.Role));
GO

UPDATE u
SET    RoleID = (SELECT r.RoleID FROM dbo.Role r WHERE r.Name = N'User')
FROM   dbo.[User] u
WHERE  u.RoleID IS NULL;
GO

ALTER TABLE dbo.[User] ALTER COLUMN RoleID INT NOT NULL;
GO

ALTER TABLE dbo.[User] ADD CONSTRAINT FK_User_Role
    FOREIGN KEY (RoleID) REFERENCES dbo.Role (RoleID);
GO

DECLARE @dfName SYSNAME, @sql NVARCHAR(300);

SELECT @dfName = dc.name
FROM   sys.default_constraints dc
JOIN   sys.columns c
       ON c.object_id = dc.parent_object_id
      AND c.column_id = dc.parent_column_id
WHERE  dc.parent_object_id = OBJECT_ID(N'dbo.[User]')
  AND  c.name = N'Role';

IF @dfName IS NOT NULL
BEGIN
    SET @sql = N'ALTER TABLE dbo.[User] DROP CONSTRAINT ' + QUOTENAME(@dfName);
    EXEC sp_executesql @sql;
END;
GO

ALTER TABLE dbo.[User] DROP COLUMN Role;
ALTER TABLE dbo.[User] DROP COLUMN FirstName;
ALTER TABLE dbo.[User] DROP COLUMN LastName;
GO

COMMIT TRANSACTION;
GO
