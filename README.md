# Kornilova MDK 01.01 — работы 5 и 6

Учебный проект по МДК 01.01 «Разработка программных модулей».

- **Работа 5** — база данных «РазработкаПО»: структура, справочники, связи.
- **Работа 6** — приложение на C#, которое регистрирует пользователя в этой базе
  через Entity Framework.

## Порядок показа

**Шаг 1 — работа 5 (база данных).**

1. Открыть `Database/install.sql` в SQL Server Management Studio и выполнить (F5).
   Скрипт сам создаст базу `РазработкаПО`: 13 таблиц, внешние ключи, справочники
   `Role` и `Position`, демо-данные.
2. Открыть `Database/demo_queries.sql` и выполнить (F5) — 7 запросов показывают
   структуру: роли и должности в отдельных таблицах, ФИО разбито на три поля,
   связи между клиентами, договорами и проектами.

**Шаг 2 — работа 6 (приложение).**

3. Открыть решение `Kornilova_MDK01.01_UserRegistration.slnx` в Visual Studio
   (или сам файл `.csproj`) и запустить проект.
4. Ввести логин и пароль — приложение добавит запись в таблицу `User`.
   Демо-пользователи: `Фёдор1`, `admin`, `manager`, пароль у всех `123`.

Проверить результат в базе:

```sql
USE [РазработкаПО];
SELECT u.UserID, u.Login, r.Name AS Role
FROM [User] u JOIN Role r ON r.RoleID = u.RoleID;
```

Демо-пароль в базе не хранится: там лежит хеш SHA-256
(`A665A45920422F9D417E4867EFDC4FB8A04A1F3FFF1FA07E998E86F7F7A27AE3`).

## Стек

- C# / .NET Framework 4.7.2 (консольное приложение)
- Entity Framework 6 (Database First, модель `Models/SoftwareCompanyModel1.edmx`)
- SQL Server Express
- Хеширование пароля — отдельная библиотека `Kornilova_HashLibrary` (SHA-256)

## Структура

```
Database/install.sql          создание базы: таблицы, связи, справочники, демо-данные
Database/demo_queries.sql     запросы для показа работы 5
Database/schema.sql           только структура таблиц
Database/migration_v2.sql     приведение старой схемы к текущей (Role, Position, ФИО)
Kornilova_MDK01.01_UserRegistration/   приложение
Kornilova_HashLibrary/                 библиотека хеширования паролей
```

## Схема базы

```
Role       RoleID, Name, Description
Position   PositionID, Name

Employee   EmployeeID, Surname, FirstName, Patronymic, PositionID -> Position,
           HireDate, Salary, Phone, Email

User       UserID, Login, Password, RoleID -> Role, EmployeeID -> Employee, CreatedDate

Client, Contract, Project, TechnicalTask, SoftwareProduct,
ProjectAssignment, Estimate, TaxPayment, Reporting
```

ФИО сотрудника хранится тремя полями, роли и должности вынесены в справочники —
данные не дублируются, связи обеспечены внешними ключами.

## Строка подключения

Находится в `Kornilova_MDK01.01_UserRegistration/App.config`:

```
data source=.\SQLEXPRESS;initial catalog=РазработкаПО;integrated security=True
```

Если SQL Server на компьютере называется иначе, достаточно поменять `data source`
на `.`, `localhost` или `(localdb)\MSSQLLocalDB`.

## Почему база переносится скриптом, а не файлом .mdf

Файл `.mdf` привязан к версии SQL Server и к правам на файловую систему, поэтому
на другом компьютере он обычно не прикрепляется. Скрипт создаёт базу с нуля
на любом сервере и от версии не зависит.
