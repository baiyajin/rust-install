# Rust Environment Setup Script
# This script adds Rust paths to system PATH environment variable

Write-Host "========================================" -ForegroundColor Cyan
Write-Host "Rust Environment Configuration Script" -ForegroundColor Cyan
Write-Host "========================================" -ForegroundColor Cyan
Write-Host ""

$InstallDir = "D:\Rust"
$RustupHome = "$InstallDir\.rustup"
$CargoHome = "$InstallDir\.cargo"
$CargoBin = "$CargoHome\bin"

# Check if directory exists
if (-not (Test-Path $CargoBin)) {
    Write-Host "[ERROR] Cargo bin directory not found: $CargoBin" -ForegroundColor Red
    Write-Host "Please run rust_install.bat first to complete Rust installation" -ForegroundColor Yellow
    pause
    exit 1
}

Write-Host "Installation Directory: $InstallDir" -ForegroundColor Green
Write-Host "RUSTUP_HOME: $RustupHome" -ForegroundColor Green
Write-Host "CARGO_HOME: $CargoHome" -ForegroundColor Green
Write-Host "Cargo Bin: $CargoBin" -ForegroundColor Green
Write-Host ""

# Get current user PATH environment variable
$currentPath = [Environment]::GetEnvironmentVariable("Path", "User")

# Check if already in PATH
if ($currentPath -like "*$CargoBin*") {
    Write-Host "[INFO] Cargo bin directory already in PATH" -ForegroundColor Yellow
} else {
    Write-Host "Adding Cargo bin directory to user PATH..." -ForegroundColor Cyan
    
    # Add to user PATH
    if ($currentPath) {
        $newPath = "$CargoBin;$currentPath"
    } else {
        $newPath = $CargoBin
    }
    [Environment]::SetEnvironmentVariable("Path", $newPath, "User")
    
    Write-Host "[SUCCESS] Added to user PATH environment variable" -ForegroundColor Green
}

# Set RUSTUP_HOME and CARGO_HOME environment variables
Write-Host "Setting RUSTUP_HOME and CARGO_HOME environment variables..." -ForegroundColor Cyan
[Environment]::SetEnvironmentVariable("RUSTUP_HOME", $RustupHome, "User")
[Environment]::SetEnvironmentVariable("CARGO_HOME", $CargoHome, "User")
Write-Host "[SUCCESS] Environment variables set" -ForegroundColor Green

Write-Host ""
Write-Host "========================================" -ForegroundColor Cyan
Write-Host "Configuration Complete!" -ForegroundColor Cyan
Write-Host "========================================" -ForegroundColor Cyan
Write-Host ""
Write-Host "Important Notes:" -ForegroundColor Yellow
Write-Host "1. Please reopen PowerShell window for environment variables to take effect" -ForegroundColor White
Write-Host "2. Or run the following command to refresh current session:" -ForegroundColor White
Write-Host '   $env:Path = [System.Environment]::GetEnvironmentVariable("Path","User") + ";" + [System.Environment]::GetEnvironmentVariable("Path","Machine")' -ForegroundColor Gray
Write-Host ""
Write-Host "3. Verify installation:" -ForegroundColor White
Write-Host "   rustc --version" -ForegroundColor Gray
Write-Host "   cargo --version" -ForegroundColor Gray
Write-Host ""

# Refresh current session environment variables
$userPath = [System.Environment]::GetEnvironmentVariable("Path", "User")
$machinePath = [System.Environment]::GetEnvironmentVariable("Path", "Machine")
if ($userPath -and $machinePath) {
    $env:Path = "$userPath;$machinePath"
} elseif ($userPath) {
    $env:Path = $userPath
} elseif ($machinePath) {
    $env:Path = $machinePath
}
$env:RUSTUP_HOME = $RustupHome
$env:CARGO_HOME = $CargoHome

Write-Host "Current session environment variables refreshed" -ForegroundColor Green
Write-Host ""

# Verify installation
Write-Host "Verifying Rust installation..." -ForegroundColor Cyan
try {
    if (Test-Path "$CargoBin\rustc.exe") {
        $rustcVersion = & "$CargoBin\rustc.exe" --version 2>&1
        Write-Host "rustc: $rustcVersion" -ForegroundColor Green
    }
    
    if (Test-Path "$CargoBin\cargo.exe") {
        $cargoVersion = & "$CargoBin\cargo.exe" --version 2>&1
        Write-Host "cargo: $cargoVersion" -ForegroundColor Green
    }
    
    Write-Host ""
    Write-Host "[SUCCESS] Rust environment configured and verified!" -ForegroundColor Green
} catch {
    Write-Host "[WARNING] Could not verify installation, but environment variables are set" -ForegroundColor Yellow
    Write-Host "Please reopen PowerShell window and run: rustc --version" -ForegroundColor Yellow
}

Write-Host ""
pause
