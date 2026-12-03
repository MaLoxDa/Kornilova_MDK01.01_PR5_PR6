using System;
using System.Windows;
using UserRegistrationWPF.Pages;

namespace UserRegistrationWPF
{
    public partial class MainWindow : Window
    {
        public MainWindow()
        {
            InitializeComponent();
            frContent.Content = new Autho();
        }

        private void btnBack_Click(object sender, RoutedEventArgs e)
        {
            if (frContent.CanGoBack)
            {
                frContent.GoBack();
            }
        }

        private void frContent_ContentRendered(object sender, EventArgs e)
        {
            if (frContent.CanGoBack)
            {
                btnBack.Visibility = Visibility.Visible;
            }
            else
            {
                btnBack.Visibility = Visibility.Hidden;
            }
        }
    }
}
