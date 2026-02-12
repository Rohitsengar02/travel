@echo off
echo ========================================
echo Flutter Fitness Module - Build Script
echo ========================================
echo.

echo Step 1: Stopping any running processes...
taskkill /F /IM dart.exe 2>nul
taskkill /F /IM flutter.exe 2>nul
taskkill /F /IM java.exe 2>nul
timeout /t 2 >nul

echo Step 2: Cleaning build...
flutter clean
timeout /t 2 >nul

echo Step 3: Getting dependencies...
flutter pub get
timeout /t 2 >nul

echo Step 4: Running the app...
echo.
echo ========================================
echo Please connect your device and press any key to continue...
echo ========================================
pause >nul

flutter run

echo.
echo ========================================
echo Build complete!
echo ========================================
pause
