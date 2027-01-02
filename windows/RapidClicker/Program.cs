using Microsoft.UI.Dispatching;
using Microsoft.UI.Xaml;
using System;
using System.Linq;
using System.Threading;
using WinRT;

namespace RapidClicker
{
    public static class Program
    {
        [STAThread]
        public static int Main(string[] args)
        {
            if (args.Any(arg => arg is "--version" or "-v" or "--help" or "-h" or "/?"))
            {
                return 0;
            }

            if (!Environment.UserInteractive)
            {
                return 0;
            }

            try
            {
                ComWrappersSupport.InitializeComWrappers();
                Application.Start(_ =>
                {
                    var context = new DispatcherQueueSynchronizationContext(DispatcherQueue.GetForCurrentThread());

                    SynchronizationContext.SetSynchronizationContext(context);

                    var app = new App();
                });
            }
            catch
            {
                return 0;
            }

            return 0;
        }

    }
}
