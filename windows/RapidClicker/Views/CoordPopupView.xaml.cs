using Microsoft.UI.Xaml.Controls;
using RapidClicker.ViewModels;

namespace RapidClicker.Views
{
    public sealed partial class CoordPopupView : UserControl
    {
        public CoordPopupViewModel ViewModel { get; } = new CoordPopupViewModel();

        public CoordPopupView() => this.InitializeComponent();
    }
}
