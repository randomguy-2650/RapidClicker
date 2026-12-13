using Microsoft.UI.Windowing;
using Microsoft.UI.Xaml;
using System;
using System.Collections.Generic;
using RapidClicker.Views;

// To learn more about WinUI, the WinUI project structure and more
// about our project templates, see: https://aka.ms.

namespace RapidClicker
{
    /// <summary>
    /// Provides application‐specific behaviour to supplement the default Application class.
    /// </summary>
    public partial class App : Application
    {
        private readonly List<Window> _windows = [];

        /// <summary>
        /// Gets the active requested theme from the main window.
        /// </summary>
        public ElementTheme CurrentTheme =>
            (m_window?.Content as FrameworkElement)?.RequestedTheme ?? ElementTheme.Default;

        /// <summary>
        /// Initialises the singleton application object.
        /// This is the first line of authored code executed,
        /// and as such is the logical equivalent of main() or WinMain().
        /// </summary>
        public App()
        {
            InitializeComponent();
        }

        /// <summary>
        /// Invoked when the application is launched.
        /// </summary>
        /// <param name="args">Details about the launch request and process.</param>
        protected override void OnLaunched(Microsoft.UI.Xaml.LaunchActivatedEventArgs args)
        {
            m_window = new MainWindow();
            RegisterWindow(m_window);
            m_window.Activate();
        }

        public void RegisterWindow(Window window)
        {
            if (!_windows.Contains(window))
            {
                _windows.Add(window);

                window.Closed += (_, _) => _windows.Remove(window);
            }

            ApplyThemeToWindow(window, CurrentTheme);
        }

        public void ApplyThemeToAllWindows(ElementTheme theme)
        {
            foreach (var window in _windows)
            {
                ApplyThemeToWindow(window, theme);
            }
        }

        private static void ApplyThemeToWindow(Window window, ElementTheme theme)
        {
            if (window.Content is FrameworkElement root)
            {
                root.RequestedTheme = theme;
            }

            if (AppWindowTitleBar.IsCustomizationSupported())
            {
                window.AppWindow.TitleBar.PreferredTheme = theme switch
                {
                    ElementTheme.Light => TitleBarTheme.Light,
                    ElementTheme.Dark => TitleBarTheme.Dark,
                    _ => TitleBarTheme.UseDefaultAppMode
                };
            }
        }

        protected static void OnExit()
        {
            Environment.Exit(0);
        }

        public Window? m_window;
    }
}
