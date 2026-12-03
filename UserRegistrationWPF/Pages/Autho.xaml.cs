using System;
using System.Linq;
using System.Windows;
using System.Windows.Controls;
using System.Windows.Media;
using System.Windows.Threading;
using Kornilova_MDK01._01_UserRegistration.Models;
using UserRegistrationWPF.Services;

namespace UserRegistrationWPF.Pages
{
    public partial class Autho : Page
    {
        private int click;
        private int failedAttempts;

        public Autho()
        {
            InitializeComponent();
            click = 0;
            failedAttempts = 0;
        }

        private void btnEnterGuest_Click(object sender, RoutedEventArgs e)
        {
            NavigationService.Navigate(new Client(null, null));
        }

        private void GenerateCaptcha()
        {
            tbCaptcha.Visibility = Visibility.Visible;
            tblCaptcha.Visibility = Visibility.Visible;

            string captchaText = CaptchaGenerator.GenerateCaptchaText(6);
            tblCaptcha.Text = captchaText;
            tblCaptcha.TextDecorations = TextDecorations.Strikethrough;

            tbCaptcha.Clear();
        }

        private void btnEnter_Click(object sender, RoutedEventArgs e)
        {
            click += 1;

            string login = tbLogin.Text.Trim();
            string password = tbPassword.Text.Trim();
            string passwordHash = Hash.HashPassword(password);

            РазработкаПОEntities db = new РазработкаПОEntities();

            User user = db.User
                          .Where(x => x.Login == login && x.Password == passwordHash)
                          .FirstOrDefault();

            string roleName = user == null
                ? null
                : db.Role.Where(r => r.RoleID == user.RoleID)
                         .Select(r => r.Name)
                         .FirstOrDefault();

            if (click == 1)
            {
                if (user != null)
                {
                    MessageBox.Show("Вы вошли под: " + roleName);
                    LoadPage(roleName, user);
                }
                else
                {
                    MessageBox.Show("Вы ввели логин или пароль неверно!");
                    tbPassword.Clear();
                    GenerateCaptcha();
                }
            }
            else
            {
                if (user != null && tbCaptcha.Text.Trim() == tblCaptcha.Text)
                {
                    MessageBox.Show("Вы вошли под: " + roleName);
                    LoadPage(roleName, user);
                }
                else
                {
                    failedAttempts += 1;
                    MessageBox.Show("Введите данные заново!");
                    tbPassword.Clear();
                    GenerateCaptcha();

                    if (failedAttempts >= 3)
                    {
                        BlockEnter();
                    }
                }
            }
        }

        private void BlockEnter()
        {
            int seconds = 30;

            btnEnter.IsEnabled = false;
            tbTimer.Text = "Повторите попытку через " + seconds + " сек.";

            DispatcherTimer timer = new DispatcherTimer();
            timer.Interval = TimeSpan.FromSeconds(1);
            timer.Tick += (s, e) =>
            {
                seconds -= 1;
                tbTimer.Text = "Повторите попытку через " + seconds + " сек.";

                if (seconds <= 0)
                {
                    timer.Stop();
                    tbTimer.Text = string.Empty;
                    btnEnter.IsEnabled = true;
                    failedAttempts = 0;
                    click = 0;
                }
            };
            timer.Start();
        }

        private void LoadPage(string roleName, User user)
        {
            click = 0;
            failedAttempts = 0;

            switch (roleName)
            {
                case "Admin":
                    NavigationService.Navigate(new Client(user, "Администратор"));
                    break;
                case "Manager":
                    NavigationService.Navigate(new Client(user, "Менеджер"));
                    break;
                default:
                    NavigationService.Navigate(new Client(user, "Пользователь"));
                    break;
            }
        }
    }
}
