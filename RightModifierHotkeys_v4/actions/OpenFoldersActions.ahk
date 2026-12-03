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
        "Downloads",
        "%USERPROFILE%\Documents",
        "%USERPROFILE%\Pictures",
        "%USERPROFILE%\Videos"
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