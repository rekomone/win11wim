# ============================================
# Windows 11 Bloatware Removal (Safe List)
# Keeps Paint, Photos, Calculator, Notepad, etc.
# Sysprep-safe
# ============================================

Write-Host "Starting bloatware removal..." -ForegroundColor Cyan

# List of apps to remove
$Bloat = @(
    "Microsoft.BingNews",
    "Microsoft.BingWeather",
    "Microsoft.GetHelp",
    "Microsoft.Getstarted",
    "Microsoft.MicrosoftOfficeHub",
    "Microsoft.MicrosoftSolitaireCollection",
    "Microsoft.People",
    "Microsoft.SkypeApp",
    "Microsoft.Todos",
    "Microsoft.WindowsFeedbackHub",
    "Microsoft.Xbox.TCUI",
    "Microsoft.XboxApp",
    "Microsoft.XboxGameOverlay",
    "Microsoft.XboxGamingOverlay",
    "Microsoft.XboxIdentityProvider",
    "Microsoft.XboxSpeechToTextOverlay",
    "Microsoft.YourPhone",
    "Microsoft.ZuneMusic",
    "Microsoft.ZuneVideo"
)

# Remove installed versions
foreach ($app in $Bloat) {
    Write-Host "Removing installed package: $app" -ForegroundColor Yellow
    Get-AppxPackage -AllUsers -Name $app | Remove-AppxPackage -AllUsers -ErrorAction SilentlyContinue
}

# Remove provisioned versions (prevents reinstall)
foreach ($app in $Bloat) {
    Write-Host "Removing provisioned package: $app" -ForegroundColor Yellow
    Get-AppxProvisionedPackage -Online | Where-Object { $_.DisplayName -eq $app } | Remove-AppxProvisionedPackage -Online -ErrorAction SilentlyContinue
}

Write-Host "Bloatware removal complete." -ForegroundColor Green
