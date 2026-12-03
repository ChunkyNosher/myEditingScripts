#NoEnv
SendMode Input
#SingleInstance Ignore

; Main function that opens all folders in tabs
OpenAllFolders() {
    ; Timing constants
    LONG_WAIT   := 2000
    MED_WAIT    := 1000
    SHORT_WAIT  := 550
    QUICK_WAIT  := 350
    
    ; Load folder paths from personal\open-folders.txt, or fall back to generic defaults
    folderArray := LoadOpenFoldersList()
    
    ; Start File Explorer
    Run, explorer.exe
    WinActivate, ahk_exe explorer.exe
    Sleep, LONG_WAIT
    
    ; Open each folder in a new tab
    totalFolders := folderArray.Length()
    Loop, % totalFolders
    {
        currentIndex := A_Index
        folderPath := folderArray[currentIndex]
        isLastFolder := (currentIndex = totalFolders)
        
        ; Focus address bar and navigate to folder
        SendInput, !d
        Sleep, QUICK_WAIT
        SendInput, % folderPath
        Sleep, QUICK_WAIT
        SendInput, {Enter}
        Sleep, SHORT_WAIT
        
        ; Only create new tab if it's NOT the last folder
        if (!isLastFolder) {
            SendInput, ^t
            Sleep, SHORT_WAIT
        }
        
        ; Slightly longer wait after the first folder to ensure stability
        if (currentIndex = 1) {
            Sleep, MED_WAIT
        }
    }
}

; Reads personal\open-folders.txt if present; otherwise returns generic defaults.
LoadOpenFoldersList() {
    folders := []
    configPath := A_ScriptDir "\personal\open-folders.txt"
    if (FileExist(configPath)) {
        FileRead, rawList, %configPath%
        Loop, Parse, rawList, `n, `r
        {
            line := Trim(A_LoopField)
            if (line = "" || SubStr(line, 1, 1) = ";")
                continue
            folders.Push(line)
        }
    }
    if (folders.Length() = 0) {
        folders.Push("Downloads")
        folders.Push(A_MyDocuments)
        folders.Push(A_Desktop)
    }
    return folders
}

; Always register the hotkey, even when included
^+Home::OpenAllFolders()

; Optional: Keep the exit hotkey for standalone use
^+Escape::ExitApp