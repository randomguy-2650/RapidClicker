using Microsoft.UI.Windowing;
using Microsoft.UI.Xaml;
using RapidClicker.ViewModels;
using WinUIEx;

namespace RapidClicker.Views
{
    public sealed partial class CompactView : WindowEx
    {
        public MainViewModel ViewModel
        {
            get;
        }

        public CompactView(MainViewModel viewModel)
        {
            ViewModel = viewModel;

            InitializeComponent();

            AppWindow.SetIcon("Assets\\appicon.ico");

            ExtendsContentIntoTitleBar = true;

            SetTitleBar(TitleBarDragArea);

            (Application.Current as App)?.RegisterWindow(this);

            if (Content is FrameworkElement rootElement)
            {
                rootElement.Loaded += CompactView_Loaded;
            }
        }

        private void CompactView_Loaded(object sender, RoutedEventArgs e)
        {
            var workArea = DisplayArea.GetFromWindowId(this.AppWindow.Id, DisplayAreaFallback.Primary).WorkArea;

            double scale = Content.XamlRoot.RasterizationScale;

            this.Move(
                workArea.X + workArea.Width - (int)((320 + 24) * scale),
                workArea.Y + (int)(24 * scale)
            );
        }
    }
}
