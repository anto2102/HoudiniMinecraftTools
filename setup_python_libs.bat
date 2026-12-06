@echo off
setlocal EnableDelayedExpansion

REM ============================================
REM 1) FIND HOUDINI (19/20/21 only)
REM ============================================

set HOUDINI_BASE=C:\Program Files\Side Effects Software

set LATEST_DIR=
for /d %%D in ("%HOUDINI_BASE%\Houdini 19.*") do set LATEST_DIR=%%D
for /d %%D in ("%HOUDINI_BASE%\Houdini 20.*") do set LATEST_DIR=%%D
for /d %%D in ("%HOUDINI_BASE%\Houdini 21.*") do set LATEST_DIR=%%D

if "%LATEST_DIR%"=="" (
    echo ERROR: No Houdini 19/20/21 installation found in:
    echo   %HOUDINI_BASE%
    pause
    exit /b 1
)

echo Found Houdini:
echo   %LATEST_DIR%
echo.

set HYTHON="%LATEST_DIR%\bin\hython.exe"

if not exist %HYTHON% (
    echo ERROR: hython.exe not found.
    echo Checked: %HYTHON%
    pause
    exit /b 1
)

echo Using hython from:
echo   %HYTHON%
echo.


REM ============================================
REM 2) DOWNLOAD get-pip.py TO SCRIPT LOCATION
REM ============================================

set SCRIPT_DIR=%~dp0
set GETPIP=%SCRIPT_DIR%get-pip.py

echo Downloading get-pip.py to:
echo   %GETPIP%
echo.

curl -L https://bootstrap.pypa.io/get-pip.py -o "%GETPIP%"

if not exist "%GETPIP%" (
    echo ERROR: Failed to download get-pip.py
    pause
    exit /b 1
)


REM ============================================
REM 3) RUN get-pip WITH HYTHON + INSTALL PKGS
REM ============================================

echo Running get-pip via hython...
%HYTHON% "%GETPIP%"

echo Installing nbtlib...
%HYTHON% -m pip install nbtlib

echo.
echo Installation complete!
pause
