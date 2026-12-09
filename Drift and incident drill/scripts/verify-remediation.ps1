
$ErrorActionPreference = "Stop"

$ProjectRoot = Split-Path $PSScriptRoot -Parent
Set-Location $ProjectRoot

Write-Host "Verifying Terraform infrastructure..." -ForegroundColor Cyan

terraform plan -detailed-exitcode

$PlanExitCode = $LASTEXITCODE

if ($PlanExitCode -eq 0) {
    Write-Host "SUCCESS: No changes detected." -ForegroundColor Green
}
elseif ($PlanExitCode -eq 2) {
    Write-Host "WARNING: Infrastructure changes still exist." -ForegroundColor Yellow
    exit 2
}
else {
    Write-Host "ERROR: Terraform plan failed." -ForegroundColor Red
    exit 1
}
