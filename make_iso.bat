@echo off
REM ============================================================
REM  Create ISO from built binaries
REM  Run after build_startpage.bat completes successfully
REM ============================================================

echo ============================================================
echo  Running postbuild (creates installable package)
echo ============================================================
tools\postbuild.cmd -sku:pro

echo.
echo ============================================================
echo  Checking postbuild errors...
echo ============================================================
if exist binaries.x86fre\build_logs\postbuild.err (
    type binaries.x86fre\build_logs\postbuild.err
)

echo.
echo ============================================================
echo  Creating ISO...
echo ============================================================
tools\oscdimg.cmd pro

echo.
echo ============================================================
echo  Done! ISO should be at D:\pro.iso
echo ============================================================
