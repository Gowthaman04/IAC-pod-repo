
$ErrorActionPreference = "Stop"

# Get Terraform project root
$ProjectRoot = Split-Path $PSScriptRoot -Parent
Set-Location -LiteralPath $ProjectRoot

Write-Host "Starting Terraform drift detection..." -ForegroundColor Cyan

# Validate Terraform configuration
terraform validate

if ($LASTEXITCODE -ne 0) {
    throw "Terraform validation failed."
}

# Run Terraform plan
terraform plan "-out=drift.tfplan"

if ($LASTEXITCODE -ne 0) {
    throw "Terraform plan failed."
}

# Save readable plan output
terraform show drift.tfplan |
    Out-File -FilePath ".\docs\drift-report.txt" -Encoding utf8

if ($LASTEXITCODE -ne 0) {
    throw "Failed to generate drift report."
}

Write-Host "Drift detection completed successfully." -ForegroundColor Green
Write-Host "Report saved to docs/drift-report.txt" -ForegroundColor Green
