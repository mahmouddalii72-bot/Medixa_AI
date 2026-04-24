@echo off
REM Batch script for Razor Pages automated fixing
REM Easy-to-use interface for non-technical users

title Razor Pages Automated Fix Tool
color 0A

echo.
echo ========================================
echo    Razor Pages Automated Fix Tool
echo ========================================
echo.

REM Check if PowerShell script exists
if not exist "razor-pages-fix-tool.ps1" (
    echo [ERROR] razor-pages-fix-tool.ps1 not found!
    echo Please make sure the script is in the same directory.
    pause
    exit /b 1
)

:menu
cls
echo.
echo ========================================
echo    Razor Pages Automated Fix Tool
echo ========================================
echo.
echo 1. Analyze Only (Check for issues)
echo 2. Fix Model Files
echo 3. Fix CSS Issues
echo 4. Fix Navigation Issues
echo 5. Fix All Issues
echo 6. Custom Fix
echo 7. Exit
echo.
set /p choice="Select an option (1-7): "

if "%choice%"=="1" goto analyze
if "%choice%"=="2" goto fix-models
if "%choice%"=="3" goto fix-css
if "%choice%"=="4" goto fix-navigation
if "%choice%"=="5" goto fix-all
if "%choice%"=="6" goto custom
if "%choice%"=="7" goto exit
goto menu

:analyze
echo.
echo [INFO] Analyzing Razor Pages for issues...
echo.
powershell -ExecutionPolicy Bypass -File "razor-pages-fix-tool.ps1" -AnalyzeOnly -Verbose
echo.
pause
goto menu

:fix-models
echo.
echo [WARNING] This will create missing Model files.
echo Press any key to continue or Ctrl+C to cancel...
pause > nul
echo.
echo [INFO] Fixing Model files...
powershell -ExecutionPolicy Bypass -File "razor-pages-fix-tool.ps1" -FixModels -Verbose
echo.
pause
goto menu

:fix-css
echo.
echo [WARNING] This will fix CSS syntax issues.
echo Press any key to continue or Ctrl+C to cancel...
pause > nul
echo.
echo [INFO] Fixing CSS issues...
powershell -ExecutionPolicy Bypass -File "razor-pages-fix-tool.ps1" -FixCSS -Verbose
echo.
pause
goto menu

:fix-navigation
echo.
echo [WARNING] This will fix navigation issues.
echo Press any key to continue or Ctrl+C to cancel...
pause > nul
echo.
echo [INFO] Fixing navigation issues...
powershell -ExecutionPolicy Bypass -File "razor-pages-fix-tool.ps1" -FixNavigation -Verbose
echo.
pause
goto menu

:fix-all
echo.
echo [WARNING] This will fix ALL detected issues.
echo Press any key to continue or Ctrl+C to cancel...
pause > nul
echo.
echo [INFO] Fixing all issues...
powershell -ExecutionPolicy Bypass -File "razor-pages-fix-tool.ps1" -FixModels -FixCSS -FixNavigation -Verbose
echo.
pause
goto menu

:custom
echo.
echo [INFO] Custom Fix Options
echo.
set /p project="Enter project path (or press Enter for current directory): "
if "%project%"=="" set project=.

echo.
echo Select fix options (separate with spaces):
echo 1. Models (-FixModels)
echo 2. CSS (-FixCSS)
echo 3. Navigation (-FixNavigation)
echo.
set /p options="Enter options (e.g., 1 2 3): "

set args=""
for %%i in (%options%) do (
    if "%%i"=="1" set args=%args% -FixModels
    if "%%i"=="2" set args=%args% -FixCSS
    if "%%i"=="3" set args=%args% -FixNavigation
)

echo.
echo [INFO] Running custom fix with options: %args%
echo.
powershell -ExecutionPolicy Bypass -File "razor-pages-fix-tool.ps1" -ProjectPath "%project%" %args% -Verbose
echo.
pause
goto menu

:exit
echo.
echo [INFO] Thank you for using Razor Pages Fix Tool!
echo.
pause
exit /b 0
