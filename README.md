# Kornilova MDK 01.01 — работы 5 и 6

Учебный проект по МДК 01.01 «Разработка программных модулей».

- **Работа 5** — база данных «РазработкаПО»: структура, справочники, связи.
- **Работа 6** — приложение WPF с авторизацией: вход по логину и паролю,
  капча после первой ошибки, блокировка после трёх неудачных попыток,
  вход гостем, переход на страницу клиента по роли пользователя.

## Порядок показа

**Шаг 1 — работа 5 (база данных).**

1. Открыть `Database/install.sql` в SQL Server Management Studio и выполнить (F5).
   Скрипт сам создаст базу `РазработкаПО`: 13 таблиц, внешние ключи, справочники
   `Role` и `Position`, демо-данные.
2. Открыть `Database/demo_queries.sql` и выполнить (F5) — 7 запросов показывают
   структуру: роли и должности в отдельных таблицах, ФИО разбито на три поля,
   связи между клиентами, договорами и проектами.

**Шаг 2 — работа 6 (авторизация).**

3. Открыть решение `Kornilova_MDK01.01_UserRegistration.slnx` в Visual Studio
   (или сам файл `UserRegistrationWPF.csproj`) и запустить проект
   **UserRegistrationWPF**.
4. Ввести логин и пароль. Демо-пользователи: `admin` (Администратор),
   `manager` (Менеджер), `Фёдор1` (Пользователь). Пароль у всех `123`.
5. После входа открывается страница клиента с логином и ролью.
   Кнопка «Войти как гость» открывает ту же страницу без пользователя.

Проверить пользователей в базе:

```sql
USE [РазработкаПО];
SELECT u.UserID, u.Login, r.Name AS Role
FROM [User] u JOIN Role r ON r.RoleID = u.RoleID;
```

Пароль в базе не хранится: там лежит хеш SHA-256
(`A665A45920422F9D417E4867EFDC4FB8A04A1F3FFF1FA07E998E86F7F7A27AE3` для `123`).

## Стек

- C# / .NET Framework 4.7.2
- WPF (Windows Presentation Foundation): `MainWindow` + `Frame` + `Page`
- Entity Framework 6 (Database First, модель `Models/SoftwareCompanyModel1.edmx`)
- SQL Server Express
- SHA-256 для пароля, генератор капчи

## Как устроена работа 6

```
MainWindow.xaml            окно с шапкой, кнопкой «Назад» и Frame для страниц
Pages/Autho.xaml           страница авторизации: логин, пароль, капча, таймер
Pages/Client.xaml          страница клиента: кто вошёл и с какой ролью
Services/CaptchaGenerator  генерация случайного текста капчи (6 символов)
Services/Hash              хеширование пароля алгоритмом SHA-256
```

Логика входа:

1. Первая попытка — проверка логина и хеша пароля в таблице `User`.
2. Если неверно — показывается капча, поле пароля очищается.
3. Со второй попытки проверяются и логин с паролем, и капча.
4. После трёх ошибок кнопка «Войти» блокируется на 30 секунд с обратным отсчётом.
5. При успехе роль берётся из таблицы `Role` по `RoleID` и открывается страница клиента.

## Структура

```
Database/install.sql          создание базы: таблицы, связи, справочники, демо-данные
Database/demo_queries.sql     запросы для показа работы 5
Database/schema.sql           только структура таблиц
Database/migration_v2.sql     приведение старой схемы к текущей (Role, Position, ФИО)
UserRegistrationWPF/          работа 6: WPF-приложение с авторизацией
Kornilova_MDK01.01_UserRegistration/   консольная регистрация пользователя (дополнительно)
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

В `UserRegistrationWPF/App.config` (и в консольном проекте):

```
data source=.\SQLEXPRESS;initial catalog=РазработкаПО;integrated security=True
```

Если SQL Server на компьютере называется иначе, достаточно поменять `data source`
на `.`, `localhost` или `(localdb)\MSSQLLocalDB`.

## Почему база переносится скриптом, а не файлом .mdf

Файл `.mdf` привязан к версии SQL Server и к правам на файловую систему, поэтому
на другом компьютере он обычно не прикрепляется. Скрипт создаёт базу с нуля
на любом сервере и от версии не зависит.
