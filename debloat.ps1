<#
.SYNOPSIS
    Win11 Debloat Lite - Safe Windows 11 Debloater & Optimizer
.DESCRIPTION
    Removes common preinstalled Windows 11 bloatware, optionally removes Microsoft Edge
    (when run as Administrator), disables background Store apps, GameDVR, Bing Start Search,
    and Advertising ID/Telemetry.
    Does NOT touch Chrome, Antigravity IDE, Android Studio, or developer tools.
#>

Write-Host "=== Win11 Debloat Lite ===" -ForegroundColor Cyan

# 1. Remove preinstalled Windows 11 bloatware
$bloatApps = @(
    "Microsoft.BingNews",
    "Microsoft.BingWeather",
    "Microsoft.BingSearch",
    "Clipchamp.Clipchamp",
    "Microsoft.549981C3F5F10", # Cortana
    "Microsoft.MicrosoftSolitaireCollection",
    "Microsoft.People",
    "Microsoft.PowerAutomateDesktop",
    "Microsoft.Todos",
    "Microsoft.WindowsFeedbackHub",
    "Microsoft.WindowsMaps",
    "Microsoft.GetHelp",
    "MicrosoftCorporationII.QuickAssist"
)

Write-Host "[1/5] Removing preinstalled bloatware..." -ForegroundColor Yellow
foreach ($app in $bloatApps) {
    Get-AppxPackage -Name $app -ErrorAction SilentlyContinue | Remove-AppxPackage -ErrorAction SilentlyContinue
}

# 2. Remove Microsoft Edge (requires Administrator privileges)
Write-Host "[2/5] Checking Microsoft Edge..." -ForegroundColor Yellow
$isAdmin = ([Security.Principal.WindowsPrincipal][Security.Principal.WindowsIdentity]::GetCurrent()).IsInRole([Security.Principal.WindowsBuiltInRole]::Administrator)
if ($isAdmin) {
    $edgeInstaller = Get-ChildItem "C:\Program Files (x86)\Microsoft\Edge\Application\*\Installer\setup.exe" -ErrorAction SilentlyContinue | Select-Object -First 1
    if ($edgeInstaller) {
        Write-Host "    Uninstalling Microsoft Edge..." -ForegroundColor Yellow
        Start-Process -FilePath $edgeInstaller.FullName -ArgumentList "--uninstall --system-level --verbose-logging --force-uninstall" -Wait -NoNewWindow
    } else {
        Write-Host "    Microsoft Edge installer not found (already removed or not installed)." -ForegroundColor DarkGray
    }
} else {
    Write-Host "    Skipped Edge removal: run PowerShell as Administrator to uninstall Microsoft Edge." -ForegroundColor DarkGray
}

# 3. Disable background Store apps from idling in RAM
Write-Host "[3/5] Disabling background Store apps..." -ForegroundColor Yellow
$bgPath = "HKCU:\Software\Microsoft\Windows\CurrentVersion\BackgroundAccessApplications"
if (-not (Test-Path $bgPath)) { New-Item -Path $bgPath -Force | Out-Null }
Set-ItemProperty -Path $bgPath -Name "GlobalUserDisabled" -Value 1 -Type DWord

# 4. Disable GameDVR / Xbox background recording
Write-Host "[4/5] Disabling GameDVR background capture..." -ForegroundColor Yellow
$gameDvrPath = "HKCU:\System\GameConfigStore"
if (Test-Path $gameDvrPath) {
    Set-ItemProperty -Path $gameDvrPath -Name "GameDVR_Enabled" -Value 0 -Type DWord
}
$appCapturePath = "HKCU:\Software\Microsoft\Windows\CurrentVersion\GameDVR"
if (-not (Test-Path $appCapturePath)) { New-Item -Path $appCapturePath -Force | Out-Null }
Set-ItemProperty -Path $appCapturePath -Name "AppCaptureEnabled" -Value 0 -Type DWord

# 5. Disable Bing web search in Start Menu & Advertising ID / Telemetry
Write-Host "[5/5] Disabling Bing Start Search & Advertising ID..." -ForegroundColor Yellow
$searchPath = "HKCU:\Software\Policies\Microsoft\Windows\Explorer"
if (-not (Test-Path $searchPath)) { New-Item -Path $searchPath -Force | Out-Null }
Set-ItemProperty -Path $searchPath -Name "DisableSearchBoxSuggestions" -Value 1 -Type DWord

$advPath = "HKCU:\Software\Microsoft\Windows\CurrentVersion\AdvertisingInfo"
if (-not (Test-Path $advPath)) { New-Item -Path $advPath -Force | Out-Null }
Set-ItemProperty -Path $advPath -Name "Enabled" -Value 0 -Type DWord

$privacyPath = "HKCU:\Software\Microsoft\Windows\CurrentVersion\Privacy"
if (Test-Path $privacyPath) {
    Set-ItemProperty -Path $privacyPath -Name "TailoredExperiencesWithDiagnosticDataEnabled" -Value 0 -Type DWord
}

Write-Host "`nDone! Restart your PC for all changes to take full effect." -ForegroundColor Green
