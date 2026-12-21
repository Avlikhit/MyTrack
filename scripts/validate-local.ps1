
$ErrorActionPreference = "Stop"

$root = Split-Path -Parent $PSScriptRoot
$solution = Join-Path $root "MyTrack\MyTrack.slnx"
$testProject = Join-Path $root "MyTrack\MyTrack.Tests\MyTrack.Tests.csproj"
$frontend = Join-Path $root "MyTrack\MyTrack.UI"

function Assert-Success {
    param([string]$Step)

    if ($LASTEXITCODE -ne 0) {
        throw "$Step failed. Push blocked."
    }
}

try {
    Write-Host "`n========================================" -ForegroundColor Cyan
    Write-Host "MyTrack - Local CI Validation" -ForegroundColor Cyan
    Write-Host "========================================" -ForegroundColor Cyan

    Set-Location $root

    Write-Host "`n[1/5] Restoring .NET dependencies..." -ForegroundColor Yellow

    dotnet restore $solution
    Assert-Success "Backend restore"

    Write-Host "`n[2/5] Building .NET solution..." -ForegroundColor Yellow

    dotnet build $solution --configuration Release --no-restore -m:1
    Assert-Success "Backend build"

    Write-Host "`n[3/5] Running backend tests..." -ForegroundColor Yellow

    dotnet test $testProject --configuration Release --no-build --no-restore
    Assert-Success "Backend tests"

    Write-Host "`n[4/5] Installing Angular dependencies..." -ForegroundColor Yellow

    Set-Location $frontend

    npm.cmd ci
    Assert-Success "Frontend dependency installation"

    Write-Host "`n[5/5] Building Angular DEV application..." -ForegroundColor Yellow

    npm.cmd run build -- --configuration=cloud-dev
    Assert-Success "Frontend build"

    Write-Host "`n========================================" -ForegroundColor Green
    Write-Host "ALL VALIDATIONS PASSED" -ForegroundColor Green
    Write-Host "========================================" -ForegroundColor Green

    exit 0
}
catch {
    Write-Host "`n========================================" -ForegroundColor Red
    Write-Host "VALIDATION FAILED - PUSH BLOCKED" -ForegroundColor Red
    Write-Host $_.Exception.Message -ForegroundColor Red
    Write-Host "========================================" -ForegroundColor Red

    exit 1
}
finally {
    Set-Location $root
}
