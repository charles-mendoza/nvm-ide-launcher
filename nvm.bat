@echo off
setlocal enabledelayedexpansion

:: --------------------------------------------------
:: Node.js Version & IDE Launcher
::
:: Copyright (c) 2026 Charles Mendoza
::
:: Licensed under the MIT License.
:: You may obtain a copy of the License at
:: https://opensource.org/licenses/MIT
:: --------------------------------------------------

set "NVM_DIR=%APPDATA%\nvm"

set i=0
for /D %%d in ("%NVM_DIR%\v*") do (
    set /a i+=1
    set "version!i!=%%~nxd"
)

:node_menu
cls
echo Select the Node.js version to use:
echo.

for /L %%n in (1,1,!i!) do (
    echo %%n. !version%%n!
)
echo.

set /p choice=Enter your choice (1-!i!): 

set "NODE_VERSION="
for /L %%n in (1,1,!i!) do (
    if "!choice!"=="%%n" set "NODE_VERSION=!version%%n!"
)

if not defined NODE_VERSION (
    echo Invalid choice. Press any key to try again...
    pause >nul
    goto node_menu
)

:: ---------------------------------------------
:: Apply Node version
:: ---------------------------------------------

set "PATH=%NVM_DIR%\%NODE_VERSION%;%PATH%"

echo.
echo Using Node.js version: %NODE_VERSION%
echo.

:: ---------------------------------------------
:: Determine project directory
:: ---------------------------------------------

set "DEFAULT_DEV_DIR=%USERPROFILE%\Dev"

if exist "%DEFAULT_DEV_DIR%" (
    set "PROJECT_DIR=%DEFAULT_DEV_DIR%"
) else if exist "%~dp0" (
    set "PROJECT_DIR=%~dp0"
) else (
    set "PROJECT_DIR=%CD%"
)

cd /d "%PROJECT_DIR%"

echo Project directory: %PROJECT_DIR%
echo.

:: ---------------------------------------------
:: Dynamic IDE Detection (Alphabetical)
:: ---------------------------------------------

set ide_count=0

call :add_ide "Antigravity" "antigravity" "antigravity ."
call :add_ide "Brackets" "brackets" "brackets ."
call :add_ide "Cursor" "cursor" "cursor ."
call :add_ide "Eclipse" "eclipse" "eclipse ."
call :add_ide "Fleet" "fleet" "fleet ."
call :add_ide "IntelliJ IDEA" "idea" "idea ."
call :add_ide "Neovim" "nvim" "nvim ."
call :add_ide "Notepad++" "notepad++" "notepad++ ."
call :add_ide "PhpStorm" "phpstorm" "phpstorm ."
call :add_ide "Sublime Text" "subl" "subl ."
call :add_ide "Visual Studio" "devenv" "devenv ."
call :add_ide "Visual Studio Code" "code" "code ."
call :add_ide "Visual Studio Code Insiders" "code-insiders" "code-insiders ."
call :add_ide "WebStorm" "webstorm" "webstorm ."
call :add_ide "Zed" "zed" "zed ."

:: Explorer (always exists)
set /a ide_count+=1
set "ide_name!ide_count!=Explorer (Open folder)"
set "ide_cmd!ide_count!=explorer ."

:: ---------------------------------------------
:: IDE Menu
:: ---------------------------------------------
:ide_menu
echo Select IDE / Editor:
echo.

for /L %%n in (1,1,!ide_count!) do (
    echo %%n. !ide_name%%n!
)
echo.

set /p ide_choice=Enter your choice (1-!ide_count!): 

if not defined ide_cmd%ide_choice% (
    echo Invalid choice.
    echo.
    goto ide_menu
)

echo Opening with !ide_name%ide_choice%!...
call !ide_cmd%ide_choice%!

cmd.exe /K
exit /b

:: ---------------------------------------------
:: Functions
:: ---------------------------------------------
:add_ide
:: %1 = Display name
:: %2 = Command to detect
:: %3 = Command to run
where %2 >nul 2>&1 || exit /b

set /a ide_count+=1
set "ide_name%ide_count%=%~1"
set "ide_cmd%ide_count%=%~3"
exit /b
