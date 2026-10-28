using System;
using System.Linq;
using System.Collections.Generic;
using Kornilova_MDK01._01_UserRegistration.Models;
using System.Data.Entity;

namespace Kornilova_MDK01._01_UserRegistration
{
    public class Helper
    {
        private static РазработкаПОEntities _context;

        public static РазработкаПОEntities GetContext()
        {
            if (_context == null)
            {
                _context = new РазработкаПОEntities();
            }
            return _context;
        }

        public static void CreateUser(User user)
        {
            var context = GetContext();
            context.User.Add(user);
            context.SaveChanges();
        }
    }
}