@echo off
echo =========================================
echo   Gatsby Portfolio Full Silent Setup
echo =========================================

:: Step 1: Download Node 14 LTS MSI silently
echo Downloading Node.js 14 LTS...
curl -L -o "%USERPROFILE%\Downloads\node-v14.21.3-x64.msi" https://nodejs.org/dist/v14.21.3/node-v14.21.3-x64.msi

:: Step 2: Install Node silently (adds Node to PATH automatically)
echo Installing Node.js silently...
msiexec /i "%USERPROFILE%\Downloads\node-v14.21.3-x64.msi" /quiet /norestart ADDLOCAL=ALL

:: Step 3: Wait until Node is installed
echo Waiting for Node.js installation to complete...
:checknode
timeout /t 3 /nobreak >nul
node -v >nul 2>&1
IF ERRORLEVEL 1 (
    goto checknode
)

:: Step 4: Verify Node and NPM
echo Node version:
node -v
echo NPM version:
npm -v

:: Step 5: Navigate to Gatsby portfolio
cd /d "%USERPROFILE%\Desktop\new-portfolio\v4"

:: Step 6: Clean old node modules
echo Cleaning old node modules...
rmdir /s /q node_modules
del package-lock.json

:: Step 7: Install dependencies
echo Installing npm dependencies...
npm install

:: Step 8: Start Gatsby development server
echo Starting Gatsby portfolio...
npm start

echo.
echo =========================================
echo Portfolio should now be running at http://localhost:8000
pause
