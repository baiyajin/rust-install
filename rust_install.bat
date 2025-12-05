@echo off
chcp 65001 >nul 2>&1
echo ========================================
echo Rust Environment Installation Script
echo ========================================
echo.

REM Get current script directory
set INSTALL_DIR=%~dp0
set INSTALL_DIR=%INSTALL_DIR:~0,-1%

REM Set Rust installation paths
set RUSTUP_HOME=%INSTALL_DIR%\.rustup
set CARGO_HOME=%INSTALL_DIR%\.cargo
set PATH=%CARGO_HOME%\bin;%PATH%

echo Installation Directory: %INSTALL_DIR%
echo RUSTUP_HOME: %RUSTUP_HOME%
echo CARGO_HOME: %CARGO_HOME%
echo.

REM Check if rustup-init.exe exists
if not exist "rustup-init.exe" (
    echo [ERROR] rustup-init.exe not found
    echo Please ensure rustup-init.exe is in the current directory
    pause
    exit /b 1
)

REM Create necessary directories
if not exist "%RUSTUP_HOME%" mkdir "%RUSTUP_HOME%"
if not exist "%CARGO_HOME%" mkdir "%CARGO_HOME%"

REM Clean up old settings if they exist and cause issues
if exist "%RUSTUP_HOME%\settings.toml" (
    echo Found existing rustup settings, backing up and removing...
    copy "%RUSTUP_HOME%\settings.toml" "%RUSTUP_HOME%\settings.toml.bak" >nul 2>&1
    del "%RUSTUP_HOME%\settings.toml" >nul 2>&1
)

REM Configure Cargo mirror source
if not exist "%CARGO_HOME%" mkdir "%CARGO_HOME%"
(
echo [source.crates-io]
echo replace-with = 'tuna'
echo.
echo [source.tuna]
echo registry = "https://mirrors.tuna.tsinghua.edu.cn/git/crates.io-index.git"
) > "%CARGO_HOME%\config.toml"

echo.
echo Starting Rust installation...
echo.

REM Try multiple mirror sources for faster download
echo Trying Chinese mirror sources for faster download...
echo.

REM Try USTC mirror first
echo Attempt 1: Using USTC mirror...
set RUSTUP_DIST_SERVER=https://mirrors.ustc.edu.cn/rust-static
set RUSTUP_UPDATE_ROOT=https://mirrors.ustc.edu.cn/rust-static/rustup
rustup-init.exe --default-toolchain stable --profile default --no-modify-path -y

if errorlevel 1 (
    echo.
    echo USTC mirror failed, trying Tsinghua mirror...
    set RUSTUP_DIST_SERVER=https://mirrors.tuna.tsinghua.edu.cn/rust-static
    set RUSTUP_UPDATE_ROOT=https://mirrors.tuna.tsinghua.edu.cn/rust-static/rustup
    rustup-init.exe --default-toolchain stable --profile default --no-modify-path -y
)

if errorlevel 1 (
    echo.
    echo All mirrors failed, using official source (may be slower)...
    set RUSTUP_DIST_SERVER=
    set RUSTUP_UPDATE_ROOT=
    rustup-init.exe --default-toolchain stable --profile default --no-modify-path -y
)

if errorlevel 1 (
    echo.
    echo [ERROR] Rust installation failed with both sources!
    echo You may need to check your network connection or try again later.
    pause
    exit /b 1
)

echo.
echo ========================================
echo Installation Complete!
echo ========================================
echo.

REM Verify installation
echo Verifying installation...
if exist "%CARGO_HOME%\bin\rustup.exe" (
    "%CARGO_HOME%\bin\rustup.exe" default stable >nul 2>&1
    if exist "%CARGO_HOME%\bin\rustc.exe" (
        "%CARGO_HOME%\bin\rustc.exe" --version
        echo.
        echo Rust installed successfully!
    ) else (
        echo [WARNING] rustc not found, but rustup is installed
        echo Try running: %CARGO_HOME%\bin\rustup.exe default stable
    )
) else (
    echo [WARNING] rustup not found, installation may be incomplete
    echo Please check the installation logs above
)

echo.
echo ========================================
echo Important Notes:
echo ========================================
echo 1. Please reopen the command window for environment variables to take effect
echo 2. Or manually set the following environment variables:
echo    RUSTUP_HOME=%RUSTUP_HOME%
echo    CARGO_HOME=%CARGO_HOME%
echo    Add "%CARGO_HOME%\bin" to PATH
echo.
echo 3. Verify installation:
echo    rustc --version
echo    cargo --version
echo.
pause
