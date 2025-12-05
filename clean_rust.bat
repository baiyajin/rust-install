@echo off
chcp 65001 >nul 2>&1
echo ========================================
echo Cleaning Rust Installation
echo ========================================
echo.

set INSTALL_DIR=%~dp0
set INSTALL_DIR=%INSTALL_DIR:~0,-1%

echo Removing old installation...
if exist "%INSTALL_DIR%\.rustup" (
    echo Removing .rustup directory...
    rmdir /s /q "%INSTALL_DIR%\.rustup"
    echo Done.
)

if exist "%INSTALL_DIR%\.cargo" (
    echo Removing .cargo directory...
    rmdir /s /q "%INSTALL_DIR%\.cargo"
    echo Done.
)

echo.
echo Cleanup complete!
echo You can now run rust_install.bat to reinstall with mirror source.
echo.
pause

