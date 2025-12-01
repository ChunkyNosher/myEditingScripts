#NoEnv         ; Recommended for performance and compatibility with future AutoHotkey releases.
SendMode Input ; Recommended for new scripts due to its superior speed and reliability.
#SingleInstance Force

; modify these if your computer is fast enough to wait less
; or so slow it needs to wait longer; times are in ms
LONG_WAIT   := 2000
MED_WAIT    := 1000
SHORT_WAIT  := 450
QUICK_WAIT  := 200

; This determines the keyboard shortcut; currently set to Ctrl + Shift + Home
^+Home::

Run, explorer.exe
WinActivate, ahk_exe explorer.exe
Sleep, LONG_WAIT

Send, !d ; simulate Alt+D to focus the address bar
Sleep, QUICK_WAIT
Send, E:\Example Folder
Sleep, QUICK_WAIT
Send, {Enter} ; Enter to go to folder
Sleep, SHORT_WAIT ; give a moment for the folder to load
Send ^t
Sleep, SHORT_WAIT

Send, !d ; simulate Alt+D to focus the address bar
Sleep, QUICK_WAIT
Send, Downloads 
Sleep, QUICK_WAIT
Send, {Enter} ; Enter to go to folder
Sleep, SHORT_WAIT ; give a moment for the folder to load
Send ^t
Sleep, SHORT_WAIT

Send, !d ; simulate Alt+D to focus the address bar
Sleep, QUICK_WAIT
Send, E:\Example Folder\Premiere Projects\Video Specific Assets and Footage\Example Project 2\Images
Sleep, QUICK_WAIT
Send, {Enter} ; Enter to go to folder
Sleep, SHORT_WAIT ; give a moment for the folder to load
Send ^t
Sleep, SHORT_WAIT

Send, !d ; simulate Alt+D to focus the address bar
Sleep, QUICK_WAIT
Send, E:\Example Folder\Premiere Projects\Video Specific Assets and Footage\Example Project 2\Video
Sleep, QUICK_WAIT
Send, {Enter} ; Enter to go to folder
Sleep, SHORT_WAIT ; give a moment for the folder to load
Send ^t
Sleep, SHORT_WAIT

Send, !d ; simulate Alt+D to focus the address bar
Sleep, QUICK_WAIT
Send, E:\Example Folder\Premiere Projects\Video Specific Assets and Footage\Example Project 2\Footage and Audio Clips
Sleep, QUICK_WAIT
Send, {Enter} ; Enter to go to folder
Sleep, SHORT_WAIT ; give a moment for the folder to load
Send ^t
Sleep, SHORT_WAIT

Send, !d ; simulate Alt+D to focus the address bar
Sleep, QUICK_WAIT
Send, E:\Example Folder\Snipping Tool and Screenshots\Screenshots
Sleep, QUICK_WAIT
Send, {Enter} ; Enter to go to folder
Sleep, SHORT_WAIT ; give a moment for the folder to load
Send ^t
Sleep, SHORT_WAIT

Send, !d ; simulate Alt+D to focus the address bar
Sleep, QUICK_WAIT
Send, E:\Example Folder\Photoshop Projects\Final Project
Sleep, QUICK_WAIT
Send, {Enter} ; Enter to go to folder
Sleep, SHORT_WAIT ; give a moment for the folder to load
Send ^t
Sleep, SHORT_WAIT

Send, !d ; simulate Alt+D to focus the address bar
Sleep, QUICK_WAIT
Send, E:\Example Folder\Recordings
Sleep, QUICK_WAIT
Send, {Enter} ; Enter to go to folder
Sleep, SHORT_WAIT ; give a moment for the folder to load
Send ^t
Sleep, SHORT_WAIT

Send, !d ; simulate Alt+D to focus the address bar
Sleep, QUICK_WAIT
Send, E:\Example Folder\Premiere Projects\Universal Assets
Sleep, QUICK_WAIT
Send, {Enter} ; Enter to go to folder
Sleep, SHORT_WAIT ; give a moment for the folder to load
Send ^t
Sleep, SHORT_WAIT

Send, !d ; simulate Alt+D to focus the address bar
Sleep, QUICK_WAIT
Send, E:\Example Folder\Premiere Projects\Universal Assets\Universal Video Assets
Sleep, QUICK_WAIT
Send, {Enter} ; Enter to go to folder
Sleep, SHORT_WAIT ; give a moment for the folder to load
Send ^t
Sleep, SHORT_WAIT

Send, !d ; simulate Alt+D to focus the address bar
Sleep, QUICK_WAIT
Send, E:\Example Folder\Premiere Projects\Universal Assets\Universal Image Assets
Sleep, QUICK_WAIT
Send, {Enter} ; Enter to go to folder
Sleep, SHORT_WAIT ; give a moment for the folder to load
Send ^t
Sleep, SHORT_WAIT

Send, !d ; simulate Alt+D to focus the address bar
Sleep, QUICK_WAIT
Send, E:\Example Folder\Premiere Projects\Universal Assets\Universal Audio Assets
Sleep, QUICK_WAIT
Send, {Enter} ; Enter to go to folder
Sleep, SHORT_WAIT ; give a moment for the folder to load
Send ^t
Sleep, SHORT_WAIT

Send, !d ; simulate Alt+D to focus the address bar
Sleep, QUICK_WAIT
Send, E:\Example Folder\Premiere Projects\Universal Assets\Universal Audio Assets\Music
Sleep, QUICK_WAIT
Send, {Enter} ; Enter to go to folder
Sleep, SHORT_WAIT ; give a moment for the folder to load
Send ^t
Sleep, SHORT_WAIT

Send, !d ; simulate Alt+D to focus the address bar
Sleep, QUICK_WAIT
Send, E:\Example Folder\Premiere Projects\Universal Assets\Universal Audio Assets\SFX
Sleep, QUICK_WAIT
Send, {Enter} ; Enter to go to folder
Sleep, SHORT_WAIT ; give a moment for the folder to load
Send ^t
Sleep, SHORT_WAIT

Send, !d ; simulate Alt+D to focus the address bar
Sleep, QUICK_WAIT
Send, E:\Example Folder\Audition Projects\Final Recordings
Sleep, QUICK_WAIT
Send, {Enter} ; Enter to go to folder
Sleep, SHORT_WAIT ; give a moment for the folder to load
Send ^t
Sleep, SHORT_WAIT

Send, !d ; simulate Alt+D to focus the address bar
Sleep, QUICK_WAIT
Send, E:\Example Folder\After Effects Projects\Final Projects
Sleep, QUICK_WAIT
Send, {Enter} ; Enter to go to folder
Sleep, SHORT_WAIT ; give a moment for the folder to load



return

^+Escape::
ExitApp
Return
