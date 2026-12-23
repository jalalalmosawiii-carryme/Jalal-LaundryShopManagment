$ErrorActionPreference = "Stop"

$root = Split-Path -Parent $MyInvocation.MyCommand.Path
$appProj = Join-Path $root "src\LaundryShopManager\LaundryShopManager.csproj"
$instProj = Join-Path $root "src\LaundryShopManager.Installer\LaundryShopManager.Installer.csproj"
$publishAppDir = Join-Path $root "artifacts\publish-app"
$payloadDir = Join-Path $root "src\LaundryShopManager.Installer\Payload"
$payloadZip = Join-Path $payloadDir "app-payload.zip"
$distDir = Join-Path $root "dist"

Write-Host "=== 1. Publishing LaundryShopManager (Release, win-x64, self-contained) ==="
if (Test-Path $publishAppDir) { Remove-Item -Recurse -Force $publishAppDir }
New-Item -ItemType Directory -Force -Path $publishAppDir | Out-Null

dotnet publish $appProj -c Release -r win-x64 --self-contained true `
    -p:PublishSingleFile=true -p:IncludeNativeLibrariesForSelfExtract=true `
    -p:EnableCompressionInSingleFile=true -p:SatelliteResourceLanguages=en%3Bar `
    -p:DebugType=None -p:DebugSymbols=false `
    -o $publishAppDir
if ($LASTEXITCODE -ne 0) { throw "Main application publish failed." }

Write-Host "=== 2. Packaging compressed payload ==="
if (Test-Path $payloadDir) { Remove-Item -Recurse -Force $payloadDir }
New-Item -ItemType Directory -Force -Path $payloadDir | Out-Null

Add-Type -AssemblyName System.IO.Compression.FileSystem
[System.IO.Compression.ZipFile]::CreateFromDirectory($publishAppDir, $payloadZip, [System.IO.Compression.CompressionLevel]::Optimal, $false)

Write-Host "=== 3. Building standalone Windows Setup Wizard (.exe) ==="
if (Test-Path $distDir) { Remove-Item -Recurse -Force $distDir }
New-Item -ItemType Directory -Force -Path $distDir | Out-Null

dotnet publish $instProj -c Release -r win-x64 --self-contained true `
    -p:PublishSingleFile=true -p:IncludeNativeLibrariesForSelfExtract=true `
    -p:EnableCompressionInSingleFile=true -p:SatelliteResourceLanguages=en%3Bar `
    -p:DebugType=None -p:DebugSymbols=false `
    -o $distDir
if ($LASTEXITCODE -ne 0) { throw "Installer publish failed." }

$setupExe = Join-Path $distDir "LaundryShopManager-Setup.exe"
if (-not (Test-Path $setupExe)) { throw "Expected installer executable not found at $setupExe" }

$sizeMb = [Math]::Round((Get-Item $setupExe).Length / 1MB, 2)
Write-Host "=== SUCCESS! Installer generated at: $setupExe ($sizeMb MB) ==="
