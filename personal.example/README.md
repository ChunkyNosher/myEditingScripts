# Personal config

The public scripts in this repo ship with generic defaults. Your own settings go in a
`personal/` folder at the repo root. That folder is gitignored by the public repo and is meant
to be **its own private git repo**, so your changes are version-tracked without ever reaching
the public GitHub repo.

Every file is optional. If a file is missing, the script uses its built-in default.

## Setup

```powershell
# from the repo root
Copy-Item -Recurse personal.example personal   # start from the examples
Remove-Item personal\README.md
cd personal
git init
git add -A
git commit -m "Initial personal config"
# optional off-machine backup to a PRIVATE repo:
# gh repo create myEditingScripts-personal --private --source . --push
```

## Layout

| File in `personal/` | Used by | What it holds |
| --- | --- | --- |
| `open-folders.txt` | `Open Folders v2.ahk` | Folders to open as Explorer tabs, one per line (`;` = comment) |
| `Accelerated_Scrolling.ahk` | `Accelerated_Scrolling_1.3.ahk` | Reassign `tooltips`, `timeout`, `boost`, `limit`, `SuspensionList` |
| `PREMIERE_MOD_Right_click_timeline.ahk` | `PREMIERE_MOD_Right_click_timeline_to_move_playhead.ahk` | Timeline panel screen bounds |
| `RightModifierHotkeys_v3.ahk` | `RightModifierHotkeys_v3.ahk` | `AutoClickerSettings` and other overrides |
| `RightModifierHotkeys_v4/` | `RightModifierHotkeys_v4` | `*.config.json`, `*.actions.json` and `backups/`, all written by the editor GUI |
| `remux.cmd` | `Remux_CFR.bat`, `RemuxDirectory_CFR.bat` | `set` overrides (log dir, vfrdet mode, faststart) |
| `yt-dlp/` | `yt-dlp batch downloader.bat`, `yt-dlp-format-checker.bat` | Download list, output dirs, browser choice |

The `.ahk` override files are `#Include`d just after the script sets its defaults, so they
only need to reassign the variables you want to change.

RightModifierHotkeys v4 and the yt-dlp scripts create their files in `personal/`
automatically on first run. They also move any legacy copies over from the old locations.
