# Flutter OneDrive Fix Script
# This script moves your project outside OneDrive to prevent build errors

Write-Host "=== Flutter OneDrive Fix ===" -ForegroundColor Cyan
Write-Host ""

# Step 1: Create Dev folder
$devPath = "C:\Dev"
if (!(Test-Path $devPath)) {
    Write-Host "Creating C:\Dev folder..." -ForegroundColor Yellow
    New-Item -ItemType Directory -Path $devPath -Force | Out-Null
}

# Step 2: Copy project
$sourcePath = "C:\Users\rohit\OneDrive\Desktop\visit"
$destPath = "C:\Dev\visit"

Write-Host "Copying project from OneDrive to C:\Dev\visit..." -ForegroundColor Yellow
Write-Host "This may take a minute..." -ForegroundColor Gray

if (Test-Path $destPath) {
    Write-Host "Removing old copy..." -ForegroundColor Gray
    Remove-Item -Path $destPath -Recurse -Force -ErrorAction SilentlyContinue
}

# Use robocopy for reliable copying
robocopy $sourcePath $destPath /E /XD build .dart_tool /XF *.lock /NFL /NDL /NJH /NJS /nc /ns /np

Write-Host "Project copied successfully!" -ForegroundColor Green
Write-Host ""

# Step 3: Navigate and clean
Set-Location $destPath
Write-Host "Cleaning Flutter project..." -ForegroundColor Yellow
flutter clean | Out-Null

# Step 4: Get dependencies
Write-Host "Getting dependencies..." -ForegroundColor Yellow
flutter pub get

Write-Host ""
Write-Host "=== Setup Complete! ===" -ForegroundColor Green
Write-Host ""
Write-Host "Your project is now at: C:\Dev\visit" -ForegroundColor Cyan
Write-Host ""
Write-Host "Running the app..." -ForegroundColor Yellow
Write-Host ""

# Step 5: Run the app
flutter run -d chrome
