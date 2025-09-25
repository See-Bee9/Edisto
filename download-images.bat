@echo off
echo 🏖️  Edisto Beach Image Downloader
echo ==================================

REM Check if image-requirements.json exists
if not exist "image-requirements.json" (
    echo ❌ Error: image-requirements.json not found
    pause
    exit /b 1
)

REM Create images directory if it doesn't exist
if not exist "images" mkdir images

echo 📥 Ready to download images...
echo.
echo ℹ️  This script will download all images with URLs in image-requirements.json
echo ℹ️  Make sure you've filled in the URLs first!
echo.
echo 📋 To use this script:
echo    1. Edit image-requirements.json and add your image URLs
echo    2. Run this script again to download the images
echo    3. Run update-html-images.bat to update the HTML
echo.

REM Check if curl is available
curl --version >nul 2>&1
if %ERRORLEVEL% neq 0 (
    echo ❌ Error: curl is not available
    echo    Please install curl or use the PowerShell script instead
    pause
    exit /b 1
)

echo ✅ curl is available
echo 🔄 To proceed with download, run:
echo    bash download-images.sh
echo.
echo    Or use PowerShell version:
echo    powershell -ExecutionPolicy Bypass -File download-images.ps1

pause