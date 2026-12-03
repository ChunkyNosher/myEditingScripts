; Personal overrides for Accelerated_Scrolling_1.3.ahk
; Copy this file to personal\Accelerated_Scrolling.ahk and adjust any settings below.
; Any variable left out keeps the default defined in Accelerated_Scrolling_1.3.ahk.

; Show scroll velocity as a tooltip while scrolling (1 = on, 0 = off)
tooltips := 0

; Scrolling session timeout in milliseconds
timeout := 800

; Additional boost factor for long scrolls (0 disables boost)
boost := 40

; Maximum simulated scroll events per wheel notch
limit := 10000

; Window criteria (one per line) where scrolling acceleration is automatically suspended
SuspensionList :=
(
"ahk_exe ExampleGame.exe
ahk_exe javaw.exe"
)
