#Requires AutoHotkey v2.0

TargetApps := ["Code.exe", "gvim.exe"]
global LastHwnd := 0
SetTimer(WatchWindowSwitch, 100)
WatchWindowSwitch() {
    global LastHwnd

    try {
        CurrentHwnd := WinGetID("A")
    } catch {
        return
    }


    if (CurrentHwnd != LastHwnd) {
        LastHwnd := CurrentHwnd

        try {
            CurrentProcess := WinGetProcessName(CurrentHwnd)
        } catch {
            return
        } 

        for app in TargetApps {
            if (CurrentProcess = app) {
                PostMessage(0x0050, 0, 0x0409, , CurrentHwnd)
                break
            }
        }

    }

}