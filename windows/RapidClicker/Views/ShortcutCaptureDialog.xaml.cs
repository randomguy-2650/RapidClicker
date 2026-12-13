using Microsoft.UI.Text;
using Microsoft.UI.Xaml;
using Microsoft.UI.Xaml.Controls;
using Microsoft.UI.Xaml.Documents;
using Microsoft.UI.Xaml.Input;
using Microsoft.UI.Xaml.Media;
using Microsoft.Windows.ApplicationModel.Resources;
using System;
using Windows.System;
using RapidClicker.ViewModels;

namespace RapidClicker.Views
{
    public sealed partial class ShortcutCaptureDialog : ContentDialog
    {
        public ShortcutCaptureDialogViewModel ViewModel { get; }

        public event Action? DialogOpened;
        public event Action? DialogClosed;

        public ShortcutCaptureDialog(string currentHotkey)
        {
            ViewModel = new ShortcutCaptureDialogViewModel(currentHotkey);

            Style = (Style)Application.Current.Resources["DefaultContentDialogStyle"];

            InitializeComponent();

            DialogOpened?.Invoke();

            var resourceLoader = new ResourceLoader();
            string rawText = resourceLoader.GetString("ShortcutCaptureDialog_Description/Text");

            SetDialogDescription(rawText);

            Loaded += (sender, args) =>
            {
                Focus(FocusState.Programmatic);
                ViewModel.OnLoaded();
            };

            Closed += (sender, args) =>
            {
                ViewModel.OnUnloaded();
                DialogClosed?.Invoke();
            };

            PreviewKeyDown += OnPreviewKeyDown;
            PreviewKeyUp += OnPreviewKeyUp;

            var app = Application.Current as App;

            if (app?.m_window?.Content is FrameworkElement element)
            {
                RequestedTheme = element.RequestedTheme;
            }
        }

        private void KeycapGrid_Loaded(object sender, RoutedEventArgs e)
        {
            if (sender is Grid grid)
            {
                ApplyKeycapTheme(grid);
                grid.ActualThemeChanged += (g, _) => ApplyKeycapTheme(g);
            }
        }

        [System.Diagnostics.CodeAnalysis.SuppressMessage("Performance", "CA1822:Mark members as static")]
        private void KeycapGrid_DataContextChanged(FrameworkElement sender, DataContextChangedEventArgs args)
        {
            ApplyKeycapTheme(sender);
        }

        private static void ApplyKeycapTheme(FrameworkElement element)
        {
            if (element is not Grid grid || grid.DataContext is not Models.ShortcutKeyItem item)
            {
                return;
            }

            string backgroundKey = item.IsInvalid ? "SystemFillColorCriticalBackgroundBrush" : "AccentFillColorDefaultBrush";
            string borderKey = item.IsInvalid ? "SystemFillColorCriticalBrush" : "AccentControlElevationBorderBrush";
            string foregroundKey = item.IsInvalid ? "SystemFillColorCriticalBrush" : "TextOnAccentFillColorPrimaryBrush";

            grid.Background = (Brush)Application.Current.Resources[backgroundKey];
            grid.BorderBrush = (Brush)Application.Current.Resources[borderKey];

            var fgBrush = (Brush)Application.Current.Resources[foregroundKey];

            foreach (var child in grid.Children)
            {
                if (child is IconElement icon)
                {
                    icon.Foreground = fgBrush;
                }
                else if (child is TextBlock text)
                {
                    text.Foreground = fgBrush;
                }
            }
        }

        private void OnPreviewKeyDown(object sender, KeyRoutedEventArgs args)
        {
            if (FocusManager.GetFocusedElement(XamlRoot) is Microsoft.UI.Xaml.Controls.Primitives.ButtonBase ||
                IsDescendantOfButton(args.OriginalSource as DependencyObject))
            {
                return;
            }

            if (args.Key == VirtualKey.Tab)
            {
                return;
            }

            args.Handled = true;

            ViewModel.ProcessKeyDown(args.Key);
        }

        private void OnPreviewKeyUp(object sender, KeyRoutedEventArgs args)
        {
            if (FocusManager.GetFocusedElement(XamlRoot) is Microsoft.UI.Xaml.Controls.Primitives.ButtonBase)
            {
                return;
            }

            if (args.Key == VirtualKey.Tab)
            {
                return;
            }

            args.Handled = true;

            ViewModel.ProcessKeyUp(args.Key);
        }

        private static bool IsDescendantOfButton(DependencyObject? element)
        {
            while (element != null)
            {
                if (element is Microsoft.UI.Xaml.Controls.Primitives.ButtonBase)
                {
                    return true;
                }

                element = VisualTreeHelper.GetParent(element);
            }

            return false;
        }

        private void SetDialogDescription(string text)
        {
            ShortcutCaptureDescription.Inlines.Clear();

            var parts = text.Split(["**"], StringSplitOptions.None);

            for (int i = 0; i < parts.Length; i++)
            {
                if (string.IsNullOrEmpty(parts[i]))
                {
                    continue;
                }

                if (i % 2 == 1)
                {
                    ShortcutCaptureDescription.Inlines.Add(new Bold
                    {
                        FontWeight = FontWeights.SemiBold,
                        Inlines = { new Run { Text = parts[i] } }
                    });
                }
                else
                {
                    ShortcutCaptureDescription.Inlines.Add(new Run { Text = parts[i] });
                }
            }
        }
    }
}
