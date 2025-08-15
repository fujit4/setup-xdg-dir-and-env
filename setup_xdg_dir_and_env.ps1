# XDG Base Directory Setup Script for PowerShell

param(
    # Skips the confirmation prompt and executes the script immediately.
    [switch]$Force
)

# Confirmation prompt
if (-not $Force.IsPresent) {
    Write-Host "This script will set up the XDG environment in 'C:\xdg'."
    Write-Host "It will create directories and set user environment variables."
    $response = Read-Host "Do you want to continue? (y/n)"
    if ($response -ne 'y' -and $response -ne 'Y') {
        Write-Host "Operation cancelled by the user."
        return
    }
}

# Define the base directory
$baseDir = "C:\xdg"

# Define XDG environment variables and their corresponding subdirectories
$xdg_dirs = @{
    "XDG_CONFIG_HOME" = "config";
    "XDG_DATA_HOME"   = "data";
    "XDG_CACHE_HOME"  = "cache";
    "XDG_STATE_HOME"  = "state";
}

Write-Host "Setting up XDG environment in $baseDir..."

# Create the base directory if it does not exist
if (-not (Test-Path -Path $baseDir)) {
    try {
        New-Item -ItemType Directory -Path $baseDir -Force -ErrorAction Stop | Out-Null
        Write-Host "Created base directory: $baseDir"
    }
    catch {
        Write-Error "Failed to create base directory: $baseDir. Please check permissions. Error: $_"
        return
    }
}

foreach ($dir in $xdg_dirs.GetEnumerator()) {
    $name = $dir.Name
    $subDir = $dir.Value
    $fullPath = Join-Path -Path $baseDir -ChildPath $subDir

    # Create subdirectory if it does not exist
    if (-not (Test-Path -Path $fullPath)) {
        try {
            New-Item -ItemType Directory -Path $fullPath -Force -ErrorAction Stop | Out-Null
            Write-Host "Created directory: $fullPath"
        }
        catch {
            Write-Error "Failed to create directory: $fullPath. Error: $_"
            # Stop script execution if a directory cannot be created
            return
        }
    }

    # Set the environment variable persistently for the current user
    try {
        [System.Environment]::SetEnvironmentVariable($name, $fullPath, [System.EnvironmentVariableTarget]::User)
        Write-Host "Set user environment variable: $name = $fullPath"
    }
    catch {
        Write-Error "Failed to set environment variable: $name. Error: $_"
    }
}

Write-Host "XDG setup complete."
Write-Host "Please restart your terminal session for the changes to take full effect."
