@echo off
REM ============================================================
REM  XP SP1 Build with FEATURE_STARTPAGE enabled
REM  
REM  USAGE:
REM   1. Copy entire NT source tree to D:\NT
REM   2. Open cmd as Administrator
REM   3. cd D:\NT
REM   4. Run this script: build_startpage.bat
REM
REM  Output: D:\binaries.x86fre
REM  ISO:    D:\pro.iso (after running make_iso.bat)
REM ============================================================

echo ============================================================
echo  XP SP1 + FEATURE_STARTPAGE Build
echo ============================================================

REM Step 1: Fix date (required for certificate signing)
echo [1/5] Setting system date to 2020-10-07...
date 2020-10-07

REM Step 2: Install signing certificate
echo [2/5] Installing driver signing certificate...
tools\x86\importpfx.exe -f tools\driver.pfx -p "" -t MACHINE
if errorlevel 1 (
    echo WARNING: Certificate install failed, build may have signing errors
)

REM Step 3: Enable FEATURE_STARTPAGE 
echo [3/5] FEATURE_STARTPAGE is enabled via common.inc

REM Step 4: Remove read-only attribute from all source files
echo [4/5] Removing read-only attributes...
attrib -r /s *.* >nul 2>&1

REM Step 5: Build
echo [5/5] Launching build environment...
echo.
echo ============================================================
echo  Command: razzle.cmd free officialbuild
echo  Then:    build /cZP
echo  FEATURE_STARTPAGE: ENABLED
echo ============================================================
echo.

call tools\razzle.cmd free officialbuild

if errorlevel 1 (
    echo.
    echo ERROR: razzle.cmd failed
    pause
    exit /b 1
)

echo.
echo ============================================================
echo  Running build /cZP...
echo ============================================================

build /cZP

if errorlevel 1 (
    echo.
    echo ============================================================
    echo  BUILD COMPLETED WITH ERRORS
    echo  Check build.err and build.log
    echo ============================================================
    echo.
    echo Common issues:
    echo   - Date not set to 2020? Try: date 2020-10-07
    echo   - Certificate not installed? Run: tools\x86\importpfx.exe -f tools\driver.pfx
    echo   - Read-only files? Run: attrib -r /s *.*
    pause
    exit /b 1
)

echo.
echo ============================================================
echo  BUILD SUCCESSFUL!
echo  Binaries: D:\binaries.x86fre
echo ============================================================
echo.
echo Next: make_iso.bat to create D:\pro.iso
echo Product Key: KJTHV-V4BVY-6R9JK-YJM7X-X7FDY
