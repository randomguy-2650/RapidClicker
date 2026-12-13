using System;

namespace RapidClicker.Services
{
    public interface IOverlayPickerService
    {
        void StartPicking(Action<int, int> onPick, Action<int, int> onMouseMove);
        void StopPicking();
    }
}
