Write-Host "=== Installing prerequisites ===" -ForegroundColor Cyan

# Core modules
Install-Module Pester -SkipPublisherCheck -Force -Scope CurrentUser
Install-Module Maester -Scope CurrentUser -Force

# Additional modules for full test coverage
Install-Module Az.Accounts, ExchangeOnlineManagement, MicrosoftTeams -Scope CurrentUser -Force

Write-Host "=== Setting up Maester test directory ===" -ForegroundColor Cyan

# Create working directory
$maesterPath = "$HOME\maester-tests"
New-Item -ItemType Directory -Path $maesterPath -Force | Out-Null
Set-Location $maesterPath

# Install default test suite
Install-MaesterTests

Write-Host "=== Connecting to Microsoft 365 services ===" -ForegroundColor Cyan

# Connect to all supported services
Connect-Maester -Service All

Write-Host "=== Running Maester tests ===" -ForegroundColor Cyan

# Run all tests
Invoke-Maester

Write-Host "=== Completed. Review the generated HTML report ===" -ForegroundColor Green