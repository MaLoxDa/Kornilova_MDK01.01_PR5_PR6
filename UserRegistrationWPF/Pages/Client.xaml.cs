using System.Windows;
using System.Windows.Controls;
using Kornilova_MDK01._01_UserRegistration.Models;

namespace UserRegistrationWPF.Pages
{
    public partial class Client : Page
    {
        public Client(User user, string role)
        {
            InitializeComponent();

            if (user == null)
            {
                tbHello.Text = "Вы вошли как гость";
                tbRole.Text = "Права: только просмотр";
            }
            else
            {
                tbHello.Text = "Добро пожаловать, " + user.Login + "!";
                tbRole.Text = "Роль: " + role;
            }
        }

        private void btnExit_Click(object sender, RoutedEventArgs e)
        {
            NavigationService.Navigate(new Autho());
        }
    }
}
