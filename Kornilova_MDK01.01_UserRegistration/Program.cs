using System;
using PasswordHasher;
using Kornilova_MDK01._01_UserRegistration.Models;

namespace Kornilova_MDK01._01_UserRegistration
{
    internal class Program
    {
        static void Main(string[] args)
        {
            Console.WriteLine("Создание новой учетной записи для пользователя");
            Console.WriteLine();

            Console.Write("Введите имя пользователя: ");
            string firstName = Console.ReadLine();

            Console.Write("Введите фамилию пользователя: ");
            string lastName = Console.ReadLine();

            Console.Write("Введите логин пользователя: ");
            string login = Console.ReadLine();

            Console.Write("Введите пароль пользователя: ");
            string password = Console.ReadLine();

            string hashedPassword = PasswordHasher.PasswordHasher.GetHash(password);
            Console.WriteLine($"Хешированный пароль пользователя: {hashedPassword}");

            try
            {
                User newUser = new User
                {
                    Login = login,
                    Password = hashedPassword,
                    Role = "User",
                    FirstName = firstName,
                    LastName = lastName,
                    CreatedDate = DateTime.Now
                };

                Helper.CreateUser(newUser);

                Console.WriteLine("Учетная запись добавлена");
            }
            catch (Exception ex)
            {
                Console.WriteLine($"Ошибка: {ex.Message}");
            }

            Console.WriteLine();
            Console.WriteLine("Нажмите любую клавишу для выхода...");
            Console.ReadKey();
        }
    }
}