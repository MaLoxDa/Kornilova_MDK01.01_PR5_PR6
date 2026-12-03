USE [РазработкаПО];
GO

SELECT u.UserID,
       u.Login,
       r.Name        AS RoleName,
       r.Description AS RoleDescription
FROM   [User] u
JOIN   Role r ON r.RoleID = u.RoleID
ORDER  BY u.UserID;
GO

SELECT e.EmployeeID,
       e.Surname + ' ' + e.FirstName + ISNULL(' ' + e.Patronymic, '') AS FIO,
       p.Name  AS Position,
       e.Salary,
       e.HireDate
FROM   Employee e
LEFT   JOIN Position p ON p.PositionID = e.PositionID
ORDER  BY e.EmployeeID;
GO

SELECT cl.Name    AS Client,
       c.Number   AS ContractNumber,
       c.Amount   AS ContractAmount,
       p.Name     AS Project,
       p.Status
FROM   Client cl
JOIN   Contract c ON c.ClientID = cl.ClientID
JOIN   Project  p ON p.ContractID = c.ContractID
ORDER  BY cl.Name;
GO

SELECT p.Name AS Project,
       e.Surname + ' ' + e.FirstName AS Employee,
       pa.Role,
       pa.Hours
FROM   ProjectAssignment pa
JOIN   Employee e ON e.EmployeeID = pa.EmployeeID
JOIN   Project  p ON p.ProjectID = pa.ProjectID
ORDER  BY p.Name, e.Surname;
GO

SELECT p.Name                    AS Project,
       c.Amount                  AS ContractAmount,
       SUM(es.Amount)            AS EstimateAmount,
       c.Amount - SUM(es.Amount) AS Difference
FROM   Project  p
JOIN   Contract c  ON c.ContractID = p.ContractID
JOIN   Estimate es ON es.ProjectID = p.ProjectID
GROUP  BY p.Name, c.Amount
ORDER  BY p.Name;
GO

SELECT r.Name AS RoleName, COUNT(u.UserID) AS UsersCount
FROM   Role r
LEFT   JOIN [User] u ON u.RoleID = r.RoleID
GROUP  BY r.Name
ORDER  BY r.Name;
GO

SELECT p.Name AS PositionName, COUNT(e.EmployeeID) AS EmployeesCount
FROM   Position p
LEFT   JOIN Employee e ON e.PositionID = p.PositionID
GROUP  BY p.Name
ORDER  BY p.Name;
GO
