#Requires AutoHotkey v2.0

; Toggleable mouse auto clicker with non-constant CPS.
; Clicks happen in phases: each phase picks a random target CPS and a random
; length, and every click interval / press duration is randomized inside it.
; All scheduling is event driven with one-shot timers, so hotkeys stay live.
class AutoClicker {
    static Running := false
    static Settings := 0
    static ButtonDown := false
    static PendingWaitMs := 1
    static PhaseCps := 1.0
    static PhaseStartTick := 0
    static PhaseLengthMs := 1

    static PressTimerFn := 0
    static ReleaseTimerFn := 0
    static TipTimerFn := 0
    static ExitFn := 0
    static CallbacksReady := false
    static ExitRegistered := false

    static Toggle(settings) {
        if (AutoClicker.Running) {
            AutoClicker.Stop()
            return false
        }

        AutoClicker.Start(settings)
        return AutoClicker.Running
    }

    static Start(settings) {
        if (AutoClicker.Running) {
            return
        }

        AutoClicker.PrepareCallbacks()
        AutoClicker.RegisterExitHandler()

        AutoClicker.Settings := settings.Clone()
        AutoClicker.ButtonDown := false
        AutoClicker.PendingWaitMs := 1

        AutoClicker.BeginPhase()

        AutoClicker.Running := true
        DllCall("winmm\timeBeginPeriod", "UInt", 1)

        if (AutoClicker.Settings["showToolTip"]) {
            AutoClicker.ShowTip("Auto Clicker: ON ("
                . AutoClicker.FormatCps(AutoClicker.Settings["cpsMin"]) "-"
                . AutoClicker.FormatCps(AutoClicker.Settings["cpsMax"]) " CPS)")
        }

        SetTimer(AutoClicker.PressTimerFn, -1)
    }

    static Stop() {
        if (!AutoClicker.Running) {
            return
        }

        AutoClicker.Running := false
        AutoClicker.CancelTimers()

        if (AutoClicker.ButtonDown) {
            Click(AutoClicker.Settings["button"] " Up")
            AutoClicker.ButtonDown := false
        }

        DllCall("winmm\timeEndPeriod", "UInt", 1)

        if (AutoClicker.Settings is Map && AutoClicker.Settings["showToolTip"]) {
            AutoClicker.ShowTip("Auto Clicker: OFF")
        }
    }

    static IsRunning() {
        return AutoClicker.Running
    }

    static DoPress() {
        if (!AutoClicker.Running) {
            return
        }

        settings := AutoClicker.Settings

        if (A_TickCount - AutoClicker.PhaseStartTick >= AutoClicker.PhaseLengthMs) {
            AutoClicker.BeginPhase()
        }

        base := 1000.0 / AutoClicker.PhaseCps
        r := (Random(-1.0, 1.0) + Random(-1.0, 1.0)) / 2.0
        interval := base * (1.0 + r * settings["jitterPct"] / 100.0)
        if (interval < 5.0) {
            interval := 5.0
        }

        intervalMs := Round(interval)

        holdMs := Random(settings["holdMinMs"], settings["holdMaxMs"])
        holdMs := Min(holdMs, intervalMs - 1)
        if (holdMs < 0) {
            holdMs := 0
        }

        releaseDelayMs := Max(1, holdMs)
        AutoClicker.PendingWaitMs := Max(1, intervalMs - releaseDelayMs)

        Click(settings["button"] " Down")
        AutoClicker.ButtonDown := true

        SetTimer(AutoClicker.ReleaseTimerFn, -releaseDelayMs)
    }

    static DoRelease() {
        if (!AutoClicker.Running) {
            return
        }

        if (AutoClicker.ButtonDown) {
            Click(AutoClicker.Settings["button"] " Up")
            AutoClicker.ButtonDown := false
        }

        SetTimer(AutoClicker.PressTimerFn, -AutoClicker.PendingWaitMs)
    }

    static BeginPhase() {
        settings := AutoClicker.Settings

        cpsMin := Float(settings["cpsMin"])
        cpsMax := Float(settings["cpsMax"])
        if (cpsMin = cpsMax) {
            AutoClicker.PhaseCps := cpsMin
        } else {
            AutoClicker.PhaseCps := Random(cpsMin, cpsMax)
        }

        phaseMin := settings["phaseMinMs"]
        phaseMax := settings["phaseMaxMs"]
        if (phaseMin = phaseMax) {
            AutoClicker.PhaseLengthMs := phaseMin
        } else {
            AutoClicker.PhaseLengthMs := Random(phaseMin, phaseMax)
        }

        AutoClicker.PhaseStartTick := A_TickCount
    }

    static PrepareCallbacks() {
        if (AutoClicker.CallbacksReady) {
            return
        }

        AutoClicker.PressTimerFn := ObjBindMethod(AutoClicker, "DoPress")
        AutoClicker.ReleaseTimerFn := ObjBindMethod(AutoClicker, "DoRelease")
        AutoClicker.TipTimerFn := ObjBindMethod(AutoClicker, "HideTip")
        AutoClicker.ExitFn := ObjBindMethod(AutoClicker, "HandleExit")
        AutoClicker.CallbacksReady := true
    }

    static CancelTimers() {
        if (!AutoClicker.CallbacksReady) {
            return
        }

        SetTimer(AutoClicker.PressTimerFn, 0)
        SetTimer(AutoClicker.ReleaseTimerFn, 0)
    }

    static RegisterExitHandler() {
        if (AutoClicker.ExitRegistered) {
            return
        }

        OnExit(AutoClicker.ExitFn)
        AutoClicker.ExitRegistered := true
    }

    static HandleExit(ExitReason, ExitCode) {
        AutoClicker.Stop()
        return 0
    }

    static ShowTip(text) {
        ToolTip(text)
        if (!AutoClicker.TipTimerFn) {
            return
        }

        SetTimer(AutoClicker.TipTimerFn, 0)
        SetTimer(AutoClicker.TipTimerFn, -1200)
    }

    static HideTip() {
        ToolTip()
    }

    static FormatCps(value) {
        text := Format("{:.1f}", value)
        if (SubStr(text, -2) = ".0") {
            text := SubStr(text, 1, StrLen(text) - 2)
        }

        return text
    }
}
