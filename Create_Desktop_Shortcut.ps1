$WshShell = New-Object -ComObject WScript.Shell

$PortableExe = Join-Path -Path $PSScriptRoot -ChildPath "YouTube_Downloader.exe"
$DistExe = Join-Path -Path $PSScriptRoot -ChildPath "dist\YouTube_Downloader\YouTube_Downloader.exe"

$IconCandidates = @(
    (Join-Path -Path $PSScriptRoot -ChildPath "assets\app_icon.ico"),
    (Join-Path -Path $PSScriptRoot -ChildPath "_internal\assets\app_icon.ico")
)
$IconFile = $IconCandidates | Where-Object { Test-Path $_ } | Select-Object -First 1

if (Test-Path $PortableExe) {
    $Target = $PortableExe
    $TargetDir = $PSScriptRoot
    $IconLoc = "$PortableExe,0"
} elseif (Test-Path $DistExe) {
    $Target = $DistExe
    $TargetDir = Join-Path -Path $PSScriptRoot -ChildPath "dist\YouTube_Downloader"
    $IconLoc = "$DistExe,0"
} else {
    $VbsPath = Join-Path -Path $PSScriptRoot -ChildPath "Launch_Downloader.vbs"
    if (Test-Path $VbsPath) {
        $Target = $VbsPath
    } else {
        $Target = Join-Path -Path $PSScriptRoot -ChildPath "Launch_Downloader.bat"
    }
    $TargetDir = $PSScriptRoot
    $IconLoc = if ($IconFile) { "$IconFile,0" } else { "" }
}

$ShortcutLocations = @(
    (Join-Path -Path ([Environment]::GetFolderPath("Desktop")) -ChildPath "Ultra Media Downloader.lnk"),
    (Join-Path -Path "$env:APPDATA\Microsoft\Windows\Start Menu\Programs" -ChildPath "Ultra Media Downloader.lnk")
)

foreach ($scPath in $ShortcutLocations) {
    try {
        $parentDir = Split-Path -Path $scPath -Parent
        if (-not (Test-Path $parentDir)) {
            New-Item -ItemType Directory -Path $parentDir -Force | Out-Null
        }
        $sc = $WshShell.CreateShortcut($scPath)
        $sc.TargetPath = $Target
        $sc.WorkingDirectory = $TargetDir
        $sc.Description = "Ultra Media Downloader [Gothic Crimson Edition] - Silent yt-dlp & gallery-dl GUI"
        if ($IconLoc) {
            $sc.IconLocation = $IconLoc
        }
        $sc.Save()
        Write-Host "Created shortcut: $scPath" -ForegroundColor Green
    } catch {
        Write-Warning "Could not create shortcut at: $scPath ($($_.Exception.Message))"
    }
}

# Flush Windows Shell icon cache so icons refresh immediately without rebooting
try {
    Add-Type -TypeDefinition @"
    using System;
    using System.Runtime.InteropServices;
    public class ShellNotify {
        [DllImport("shell32.dll")]
        public static extern void SHChangeNotify(int wEventId, int uFlags, IntPtr dwItem1, IntPtr dwItem2);
    }
"@
    [ShellNotify]::SHChangeNotify(0x08000000, 0, [IntPtr]::Zero, [IntPtr]::Zero)
    Write-Host "Windows Shell icon cache refreshed successfully!" -ForegroundColor Cyan
} catch {
    # Non-critical fallback
}
