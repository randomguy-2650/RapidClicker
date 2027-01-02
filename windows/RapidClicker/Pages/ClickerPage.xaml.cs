using System.Linq;
using Microsoft.UI.Xaml.Controls;
using Microsoft.UI.Xaml.Input;
using Microsoft.UI.Xaml.Navigation;
using RapidClicker.ViewModels;

namespace RapidClicker.Pages
{
    public sealed partial class ClickerPage : Page
    {
        public MainViewModel? ViewModel
        {
            get; private set;
        }

        public ClickerPage()
        {
            InitializeComponent();
        }

        protected override void OnNavigatedTo(NavigationEventArgs e)
        {
            base.OnNavigatedTo(e);

            if (e.Parameter is MainViewModel viewModel)
            {
                ViewModel = viewModel;
                Bindings.Update();
            }
        }

        private void TextBox_TextChanged(object sender, TextChangedEventArgs e)
        {
            var textBox = (TextBox)sender;

            if (string.IsNullOrEmpty(textBox.Text))
            {
                return;
            }

            int max = 9999;

            if (textBox.Tag != null && int.TryParse(textBox.Tag.ToString(), out int parsedMax))
            {
                max = parsedMax;
            }

            string digitsOnly = new([.. textBox.Text.Where(char.IsDigit)]);

            if (textBox.Text != digitsOnly)
            {
                textBox.Text = digitsOnly;
                textBox.SelectionStart = textBox.Text.Length;

                return;
            }

            if (int.TryParse(textBox.Text, out int value) && value > max)
            {
                textBox.Text = max.ToString();
                textBox.SelectionStart = textBox.Text.Length;
            }
        }
    }
}
