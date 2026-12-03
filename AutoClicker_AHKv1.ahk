; ============================================================================
; AutoClicker_AHKv1.ahk
; AutoHotkey v1.1 hold-to-click auto clicker (originally ported from
; RightModifierHotkeys_v4\core\AutoClicker.ahk).
;
; Toggle() arms/disarms it. While armed, the physical left button is
; intercepted: holding it runs the clicker, releasing it stops the clicker.
; A quick tap still produces one normal click.
;
; Timing while clicking: random CPS phases (a "high" phase is never followed
; by another high phase), jittered click intervals, random press hold times,
; all event driven with one-shot timers (no blocking loops).
;   AutoClicker.Toggle(settings)  ; true when armed, false when disarmed
;   AutoClicker.Arm(settings)
;   AutoClicker.Disarm()
;   AutoClicker.IsArmed()
; ============================================================================

class AutoClicker {
    static Armed := false
    static Bursting := false
    static Settings := 0
    static ButtonDown := false
    static PendingWaitMs := 1
    static PhaseCps := 1.0
    static PhaseStartTick := 0
    static PhaseLengthMs := 1
    static LastPhaseHigh := false

    static PressTimerFn := 0
    static ReleaseTimerFn := 0
    static TipTimerFn := 0
    static ExitFn := 0
    static CallbacksReady := false
    static ExitRegistered := false

    Toggle(settings) {
        if (AutoClicker.Armed) {
            AutoClicker.Disarm()
            return false
        }

        AutoClicker.Arm(settings)
        return AutoClicker.Armed
    }

    Arm(settings) {
        if (AutoClicker.Armed) {
            return
        }

        AutoClicker.PrepareCallbacks()
        AutoClicker.RegisterExitHandler()

        AutoClicker.Settings := settings.Clone()
        AutoClicker.Bursting := false
        AutoClicker.ButtonDown := false
        AutoClicker.PendingWaitMs := 1
        AutoClicker.LastPhaseHigh := false
        ; Zero-length phase so the first press of the first hold rolls a fresh one.
        AutoClicker.PhaseStartTick := 0
        AutoClicker.PhaseLengthMs := 0

        AutoClicker.Armed := true
        DllCall("winmm\timeBeginPeriod", "UInt", 1)

        if (AutoClicker.Settings["showToolTip"]) {
            tip := "Auto Clicker: ARMED - hold left click (" . AutoClicker.FormatCps(AutoClicker.Settings["cpsMin"]) . "-" . AutoClicker.FormatCps(AutoClicker.Settings["cpsMax"]) . " CPS)"
            AutoClicker.ShowTip(tip)
        }
    }

    Disarm() {
        if (!AutoClicker.Armed) {
            return
        }

        AutoClicker.EndBurst()
        AutoClicker.Armed := false
        DllCall("winmm\timeEndPeriod", "UInt", 1)

        if (IsObject(AutoClicker.Settings) && AutoClicker.Settings["showToolTip"]) {
            AutoClicker.ShowTip("Auto Clicker: OFF")
        }
    }

    IsArmed() {
        return AutoClicker.Armed
    }

    ; Physical left button pressed while armed.
    BeginBurst() {
        if (!AutoClicker.Armed || AutoClicker.Bursting) {
            return
        }

        AutoClicker.Bursting := true
        ; First click lands immediately, like a normal click would.
        AutoClicker.DoPress()
    }

    ; Physical left button released (or clicker disarmed / exiting).
    EndBurst() {
        AutoClicker.Bursting := false
        AutoClicker.CancelTimers()

        if (AutoClicker.ButtonDown) {
            SetMouseDelay, -1
            button := AutoClicker.Settings["button"]
            Click, %button% Up
            AutoClicker.ButtonDown := false
        }
    }

    DoPress() {
        if (!AutoClicker.Bursting) {
            return
        }

        ; Safety net: if the release hotkey was ever missed, stop as soon as the
        ; physical button is found up (the mouse hook makes "P" state reliable).
        if (!GetKeyState("LButton", "P")) {
            AutoClicker.EndBurst()
            return
        }

        ; Timer threads start with the default mouse delay; Click would then
        ; sleep 10 ms per event and distort the timing.
        SetMouseDelay, -1

        settings := AutoClicker.Settings

        if (A_TickCount - AutoClicker.PhaseStartTick >= AutoClicker.PhaseLengthMs) {
            AutoClicker.BeginPhase()
        }

        base := 1000.0 / AutoClicker.PhaseCps
        Random, r1, -1.0, 1.0
        Random, r2, -1.0, 1.0
        r := (r1 + r2) / 2.0
        interval := base * (1.0 + r * settings["jitterPct"] / 100.0)
        if (interval < 5.0) {
            interval := 5.0
        }

        intervalMs := Round(interval)

        holdMin := settings["holdMinMs"]
        holdMax := settings["holdMaxMs"]
        Random, holdMs, %holdMin%, %holdMax%
        holdMs := Min(holdMs, intervalMs - 1)
        if (holdMs < 0) {
            holdMs := 0
        }

        releaseDelayMs := Max(1, holdMs)
        AutoClicker.PendingWaitMs := Max(1, intervalMs - releaseDelayMs)

        button := settings["button"]
        Click, %button% Down
        AutoClicker.ButtonDown := true

        fn := AutoClicker.ReleaseTimerFn
        delay := -releaseDelayMs
        SetTimer, %fn%, %delay%
    }

    DoRelease() {
        if (!AutoClicker.Bursting) {
            return
        }

        SetMouseDelay, -1

        if (AutoClicker.ButtonDown) {
            button := AutoClicker.Settings["button"]
            Click, %button% Up
            AutoClicker.ButtonDown := false
        }

        fn := AutoClicker.PressTimerFn
        delay := -AutoClicker.PendingWaitMs
        SetTimer, %fn%, %delay%
    }

    BeginPhase() {
        settings := AutoClicker.Settings

        ; Adding 0.0 forces floating point bounds so v1's Random returns a
        ; float instead of an integer.
        cpsMin := settings["cpsMin"] + 0.0
        cpsMax := settings["cpsMax"] + 0.0

        ; Phases above the threshold count as "high". A high phase is never
        ; followed by another high phase: the next one is rolled from the low
        ; band only. After a low phase the full range is available again.
        threshold := settings.HasKey("highCpsThreshold") ? settings["highCpsThreshold"] + 0.0 : (cpsMin + cpsMax) / 2.0
        if (threshold < cpsMin || threshold > cpsMax) {
            threshold := (cpsMin + cpsMax) / 2.0
        }
        if (AutoClicker.LastPhaseHigh) {
            cpsMax := threshold
        }

        if (cpsMin = cpsMax) {
            AutoClicker.PhaseCps := cpsMin
        } else {
            Random, cps, %cpsMin%, %cpsMax%
            AutoClicker.PhaseCps := cps
        }
        AutoClicker.LastPhaseHigh := (AutoClicker.PhaseCps > threshold)

        phaseMin := settings["phaseMinMs"]
        phaseMax := settings["phaseMaxMs"]
        if (phaseMin = phaseMax) {
            AutoClicker.PhaseLengthMs := phaseMin
        } else {
            Random, phaseLen, %phaseMin%, %phaseMax%
            AutoClicker.PhaseLengthMs := phaseLen
        }

        AutoClicker.PhaseStartTick := A_TickCount
    }

    PrepareCallbacks() {
        if (AutoClicker.CallbacksReady) {
            return
        }

        AutoClicker.PressTimerFn := ObjBindMethod(AutoClicker, "DoPress")
        AutoClicker.ReleaseTimerFn := ObjBindMethod(AutoClicker, "DoRelease")
        AutoClicker.TipTimerFn := ObjBindMethod(AutoClicker, "HideTip")
        AutoClicker.ExitFn := ObjBindMethod(AutoClicker, "HandleExit")
        AutoClicker.CallbacksReady := true
    }

    CancelTimers() {
        if (!AutoClicker.CallbacksReady) {
            return
        }

        fn := AutoClicker.PressTimerFn
        SetTimer, %fn%, Off
        fn := AutoClicker.ReleaseTimerFn
        SetTimer, %fn%, Off
    }

    RegisterExitHandler() {
        if (AutoClicker.ExitRegistered) {
            return
        }

        fn := AutoClicker.ExitFn
        OnExit(fn)
        AutoClicker.ExitRegistered := true
    }

    HandleExit(ExitReason, ExitCode) {
        AutoClicker.Disarm()
        return 0
    }

    ShowTip(text) {
        ToolTip, %text%
        if (!AutoClicker.TipTimerFn) {
            return
        }

        fn := AutoClicker.TipTimerFn
        SetTimer, %fn%, Off
        SetTimer, %fn%, -1200
    }

    HideTip() {
        ToolTip
    }

    FormatCps(value) {
        text := Format("{:.1f}", value)
        ; v1 quirk: SubStr(text, -1) returns the last TWO characters.
        if (SubStr(text, -1) = ".0") {
            text := SubStr(text, 1, StrLen(text) - 2)
        }

        return text
    }
}

; While armed, take over the physical left button. Clicks the script sends
; itself don't trigger these (SendLevel 0 never fires #InputLevel 0 hotkeys).
#If AutoClicker.Armed
*LButton::AutoClicker.BeginBurst()
*LButton Up::AutoClicker.EndBurst()
#If
