@echo off
setlocal enabledelayedexpansion

title ColourTex HR - Windows iOS Project Prep

echo ==================================================
echo ColourTex HR - Windows iOS Project Prep (.bat)
echo ==================================================

:: Add portable Node.js path if present in E:\node-v26.14.0-win-x64
if exist "E:\node-v26.14.0-win-x64\node.exe" (
    set "PATH=E:\node-v26.14.0-win-x64;%PATH%"
)

where node >nul 2>nul
if errorlevel 1 (
    echo [ERROR] Node.js nahi mila! Kripya Node.js install karein ya E:\node-v26.14.0-win-x64 rakhein.
    pause
    exit /b 1
)

if not exist "www" mkdir "www"

if exist "attendance_payroll.html" (
    copy /Y "attendance_payroll.html" "www\index.html" >nul
) else if exist "index.html" (
    copy /Y "index.html" "www\index.html" >nul
) else if not exist "www\index.html" (
    echo [ERROR] attendance_payroll.html ya index.html nahi mila!
    pause
    exit /b 1
)

if not exist "package.json" (
    call npm init -y >nul
)

echo [1/3] Installing Capacitor iOS packages...
call npm install --no-audit --no-fund @capacitor/core@7 @capacitor/cli@7 @capacitor/ios@7
if errorlevel 1 (
    echo [ERROR] npm install fail ho gaya.
    pause
    exit /b 1
)

if not exist "capacitor.config.json" (
    (
        echo {
        echo   "appId": "com.colourtex.dom12.payroll",
        echo   "appName": "ColourTex HR",
        echo   "webDir": "www",
        echo   "server": {
        echo     "androidScheme": "https",
        echo     "iosScheme": "https"
        echo   }
        echo }
    ) > "capacitor.config.json"
)

if not exist "ios" (
    echo [2/3] Adding iOS platform...
    call npx cap add ios
    if errorlevel 1 (
        echo [ERROR] npx cap add ios fail ho gaya.
        pause
        exit /b 1
    )
)

echo [3/3] Syncing web assets to iOS...
call npx cap copy ios
call npx cap sync ios

echo ==================================================
echo SUCCESS! 'ios' folder aur files taiyar hain.
echo Ab 'ios', 'www', 'package.json', aur 'capacitor.config.json'
echo ko GitHub repository mein upload karein.
echo ==================================================
pause