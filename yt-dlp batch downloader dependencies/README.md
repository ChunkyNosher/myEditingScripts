# yt-dlp Batch Downloader Dependencies

This folder holds the format detector, temporary working files, and encoding logs
for the yt-dlp batch downloader and format checker.

| File or directory | Description |
|-------------------|-------------|
| `format_detector.ps1` | Reads yt-dlp format metadata |
| `temp_format_check.json` | Temporary metadata for format detection |
| `logs/` | Encoding session logs with timestamps and processing details |

## User files

Both batch scripts store user files in the gitignored `personal\yt-dlp\` folder
at the repo root.

| File | Description |
|------|-------------|
| `yt_download_list.txt` | List of YouTube URLs to download |
| `video_dir.txt` | Video download directory path |
| `audio_dir.txt` | Audio download directory path |
| `thumbnail_dir.txt` | Thumbnail download directory path |
| `browser_choice.txt` | Browser used for cookie extraction (firefox, chrome, edge) |

## Migration

Both scripts create the user folder on launch. If a user file is missing there,
they move the legacy copy from the dependencies folder or the repo root, in
that order. The downloader also migrates the old logs folder to the
dependencies folder's `logs/` subdirectory.
