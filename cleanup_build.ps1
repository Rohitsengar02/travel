
Write-Host "Killing processes..."
taskkill /F /IM dart.exe /T
taskkill /F /IM flutter.bat /T
taskkill /F /IM java.exe /T
taskkill /F /IM openjdkplatform.exe /T

Start-Sleep -Seconds 2

Write-Host "Removing directories..."
Remove-Item -Recurse -Force build -ErrorAction SilentlyContinue
Remove-Item -Recurse -Force .dart_tool -ErrorAction SilentlyContinue
Remove-Item -Recurse -Force windows/flutter/ephemeral -ErrorAction SilentlyContinue
Remove-Item -Recurse -Force linux/flutter/ephemeral -ErrorAction SilentlyContinue
Remove-Item -Recurse -Force macos/Flutter/ephemeral -ErrorAction SilentlyContinue

Write-Host "Running flutter clean..."
flutter clean

Write-Host "Running flutter pub get..."
flutter pub get

Write-Host "Done! Try running the app now."
