using Microsoft.UI.Xaml;
using Microsoft.UI.Xaml.Controls;
using Microsoft.UI.Xaml.Navigation;
using System;
using System.IO;
using System.Threading.Tasks;
using Windows.Storage;
using Windows.System;
using RapidClicker.ViewModels;

namespace RapidClicker.Pages
{
    public sealed partial class SettingsPage : Page
    {
        private const string LicenseFileName = "LICENSE.md";
        private const string ThirdPartyNoticesFileName = "THIRD-PARTY-NOTICES.md";

        private const string LicenseFallbackURL = "https://github.com/randomguy-2650/RapidClicker/blob/main/LICENSE.md";
        private const string ThirdPartyNoticesFallbackURL = "https://github.com/randomguy-2650/RapidClicker/blob/main/THIRD-PARTY-NOTICES.md";

        public SettingsViewModel? ViewModel
        {
            get; private set;
        }

        public SettingsPage()
        {
            InitializeComponent();

            ToolTipService.SetToolTip(MITLicenseHyperlinkButton, GetDocumentTooltip(LicenseFileName, LicenseFallbackURL));
            ToolTipService.SetToolTip(ThirdPartyNoticesHyperlinkButton, GetDocumentTooltip(ThirdPartyNoticesFileName, ThirdPartyNoticesFallbackURL));

            Loaded += (sender, args) =>
            {
                if (XamlRoot?.Content is FrameworkElement root)
                {
                    ViewModel?.ApplyThemeToRoot(root);
                }

                FocusTitle();
            };
        }

        protected override void OnNavigatedTo(NavigationEventArgs e)
        {
            base.OnNavigatedTo(e);

            if (e.Parameter is SettingsViewModel viewModel)
            {
                ViewModel = viewModel;
                Bindings.Update();
            }
        }

        public void FocusTitle()
        {
            SettingsTitle.Focus(FocusState.Programmatic);
        }

        private async void GitHubRepositorySettingsCard_Click(object sender, RoutedEventArgs e)
        {
            await Launcher.LaunchUriAsync(new Uri("https://github.com/randomguy-2650/RapidClicker"));
        }

        private async void ReportIssueSettingsCard_Click(object sender, RoutedEventArgs e)
        {
            await Launcher.LaunchUriAsync(new Uri("https://github.com/randomguy-2650/RapidClicker/issues/new/choose"));
        }

        private async void MitLicenseHyperlinkButton_Click(object sender, RoutedEventArgs e) =>
            await OpenDocumentWithFallbackAsync(LicenseFileName, LicenseFallbackURL);

        private async void ThirdPartyNoticesHyperlinkButton_Click(object sender, RoutedEventArgs e) =>
            await OpenDocumentWithFallbackAsync(ThirdPartyNoticesFileName, ThirdPartyNoticesFallbackURL);

        private static string GetLocalDocumentPath(string fileName)
        {
            string exeDir = Path.GetDirectoryName(Environment.ProcessPath) ?? AppContext.BaseDirectory;

            return Path.Combine(exeDir, fileName);
        }

        private static string GetDocumentTooltip(string fileName, string fallbackUrl)
        {
            string localPath = GetLocalDocumentPath(fileName);

            return File.Exists(localPath) ? localPath : fallbackUrl;
        }

        private static async Task OpenDocumentWithFallbackAsync(string fileName, string fallbackUrl)
        {
            string localPath = GetLocalDocumentPath(fileName);

            if (File.Exists(localPath))
            {
                var file = await StorageFile.GetFileFromPathAsync(localPath);

                await Launcher.LaunchFileAsync(file);

                return;
            }

            await Launcher.LaunchUriAsync(new Uri(fallbackUrl));
        }
    }
}
