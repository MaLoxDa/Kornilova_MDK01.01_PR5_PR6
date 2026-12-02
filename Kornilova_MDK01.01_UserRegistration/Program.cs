using System;
using System.Linq;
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

            Console.Write("Введите логин пользователя: ");
            string login = Console.ReadLine();

            Console.Write("Введите пароль пользователя: ");
            string password = Console.ReadLine();

            string hashedPassword = PasswordHasher.PasswordHasher.GetHash(password);
            Console.WriteLine($"Хешированный пароль пользователя: {hashedPassword}");

            try
            {
                int roleId = Helper.GetContext().Role
                    .Where(r => r.Name == "User")
                    .Select(r => r.RoleID)
                    .First();

                User newUser = new User
                {
                    Login = login,
                    Password = hashedPassword,
                    RoleID = roleId,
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
