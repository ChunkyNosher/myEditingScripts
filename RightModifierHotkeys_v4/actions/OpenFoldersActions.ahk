#Requires AutoHotkey v2.0

RegisterOpenFoldersActions(registry) {
    OpenFolders_RegisterAction(registry, "open_all_folders", OpenAllFolders)
}

OpenAllFolders() {
    longWait := 2000
    medWait := 1000
    shortWait := 550
    quickWait := 350

    folderPaths := [
        "D:\Example External Drive",
        "Downloads",
        "D:\Example External Drive\Premiere Projects\Video Specific Assets and Footage\Example Project\Images",
        "D:\Example External Drive\Premiere Projects\Video Specific Assets and Footage\Example Project\Video",
        "D:\Example External Drive\Premiere Projects\Video Specific Assets and Footage\Example Project\Footage and Audio Clips",
        "E:\Example Folder\Snipping Tool and Screenshots\Screenshots",
        "E:\Example Folder\Photoshop Projects\Final Project",
        "E:\Example Folder\Recordings",
        "D:\Example External Drive\Premiere Projects\Universal Assets",
        "D:\Example External Drive\Premiere Projects\Universal Assets\Universal Video Assets",
        "D:\Example External Drive\Premiere Projects\Universal Assets\Universal Image Assets",
        "D:\Example External Drive\Premiere Projects\Universal Assets\Universal Audio Assets",
        "D:\Example External Drive\Premiere Projects\Universal Assets\Universal Audio Assets\Music",
        "D:\Example External Drive\Premiere Projects\Universal Assets\Universal Audio Assets\SFX",
        "E:\Example Folder\Audition Projects\Final Recordings",
        "E:\Example Folder\After Effects Projects\Final Projects"
    ]

    Run("explorer.exe")
    WinActivate("ahk_exe explorer.exe")
    Sleep(longWait)

    totalFolders := folderPaths.Length
    for index, folderPath in folderPaths {
        SendInput("!d")
        Sleep(quickWait)
        SendText(folderPath)
        Sleep(quickWait)
        SendInput("{Enter}")
        Sleep(shortWait)

        if index != totalFolders {
            SendInput("^t")
            Sleep(shortWait)
        }

        if index = 1 {
            Sleep(medWait)
        }
    }

    return totalFolders
}

OpenFolders_RegisterAction(registry, actionId, callback) {
    if HasMethod(registry, "Register") {
        registry.Register(actionId, callback)
        return
    }

    if registry is Map {
        registry[actionId] := callback
        return
    }

    throw TypeError("Registry must expose Register() or be a Map.")
}