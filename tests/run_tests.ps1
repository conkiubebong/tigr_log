# Runs the tigr_log test from a clean checkout:
#   powershell -NoProfile -ExecutionPolicy Bypass -File tests\run_tests.ps1 [-Daomai <daomai.exe>]
param([string]$Daomai = 'daomai')
Set-Location (Split-Path -Parent $PSScriptRoot)
& $Daomai run --path . tests/probe.tg
if ($LASTEXITCODE -ne 0) { Write-Host 'FAILED: tests/probe.tg'; exit 1 }
Write-Host 'tigr_log: all tests passed'
exit 0