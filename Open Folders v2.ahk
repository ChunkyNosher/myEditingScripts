#NoEnv
SendMode Input
#SingleInstance Ignore

; Main function that opens all folders in tabs
OpenAllFolders() {
    ; Timing constants
    LONG_WAIT   := 2000
    MED_WAIT    := 1000
    SHORT_WAIT  := 450
    QUICK_WAIT  := 200
    
    ; Define folder paths directly in the function
    folderArray := []
    folderArray.Push("D:\Example External Drive")
    folderArray.Push("Downloads")
    folderArray.Push("D:\Example External Drive\Premiere Projects\Video Specific Assets and Footage\Example Project\Images")
    folderArray.Push("D:\Example External Drive\Premiere Projects\Video Specific Assets and Footage\Example Project\Video")
    folderArray.Push("D:\Example External Drive\Premiere Projects\Video Specific Assets and Footage\Example Project\Footage and Audio Clips")
    folderArray.Push("E:\Example Folder\Snipping Tool and Screenshots\Screenshots")
    folderArray.Push("E:\Example Folder\Photoshop Projects\Final Project")
    folderArray.Push("E:\Example Folder\Recordings")
    folderArray.Push("D:\Example External Drive\Premiere Projects\Universal Assets")
    folderArray.Push("D:\Example External Drive\Premiere Projects\Universal Assets\Universal Video Assets")
    folderArray.Push("D:\Example External Drive\Premiere Projects\Universal Assets\Universal Image Assets")
    folderArray.Push("D:\Example External Drive\Premiere Projects\Universal Assets\Universal Audio Assets")
    folderArray.Push("D:\Example External Drive\Premiere Projects\Universal Assets\Universal Audio Assets\Music")
    folderArray.Push("D:\Example External Drive\Premiere Projects\Universal Assets\Universal Audio Assets\SFX")
    folderArray.Push("E:\Example Folder\Audition Projects\Final Recordings")
    folderArray.Push("E:\Example Folder\After Effects Projects\Final Projects")
    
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

; Always register the hotkey, even when included
^+Home::OpenAllFolders()

; Optional: Keep the exit hotkey for standalone use
^+Escape::ExitApp