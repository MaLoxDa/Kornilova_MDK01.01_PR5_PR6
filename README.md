# Kornilova MDK 01.01 — модуль регистрации пользователей

Учебный проект по МДК 01.01 «Разработка программных модулей».
Работа 6: приложение на C#, которое регистрирует пользователя в базе данных
«РазработкаПО» через Entity Framework.

## Стек

- C# / .NET Framework 4.7.2 (консольное приложение)
- Entity Framework 6 (Database First, модель `Models/SoftwareCompanyModel1.edmx`)
- SQL Server Express
- Хеширование пароля — отдельная библиотека `Kornilova_HashLibrary` (SHA-256)

## Структура

```
Database/install.sql          скрипт создания базы: таблицы, связи, справочники, демо-данные
Database/demo_queries.sql     запросы для демонстрации структуры базы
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

## Как запустить

1. Открыть `Database/install.sql` в SQL Server Management Studio
   и выполнить (F5). Будет создана база `РазработкаПО` с демо-данными.
2. Открыть решение `Kornilova_MDK01.01_UserRegistration.slnx` в Visual Studio
   (или сам файл `.csproj`) и запустить проект.
3. Ввести логин и пароль — приложение добавит запись в таблицу `User`.

Демо-пользователи: `Фёдор1`, `admin`, `manager`, пароль у всех `123`
(в базе хранится хеш SHA-256, а не сам пароль).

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
