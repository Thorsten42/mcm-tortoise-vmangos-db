# SPDX-License-Identifier: GPL-2.0-or-later
# Build a timestamped, validated migration from the *.sql files in this wip_updates directory.
# Usage: create_update.ps1 [-Target world|character|auth]
$ErrorActionPreference = 'Stop'
$Target = 'world'
$Help = $false
for ($i = 0; $i -lt $args.Count; $i++) {
    $a = [string]$args[$i]
    if ($a -in @('--target', '-Target')) { $i++; $Target = [string]$args[$i] }
    elseif ($a -in @('--help', '-Help')) { $Help = $true }
    else { Write-Error "Error: unknown argument: $a"; exit 2 }
}
if ($Help) { Write-Host 'Usage: create_update.ps1 --target world|character|auth'; exit 0 }
if ($Target -notin @('world', 'character', 'auth')) { Write-Error 'Error: target must be world, character or auth'; exit 1 }
$suffix = switch ($Target) { 'world' { 'world' } 'character' { 'characters' } 'auth' { 'logon' } }
$scriptDir = Split-Path -Parent $MyInvocation.MyCommand.Path
$timestamp = [DateTime]::Now.ToString('yyyyMMddHHmmss')
$generated = [DateTime]::UtcNow.ToString('yyyy-MM-ddTHH:mm:ssZ')
$outputDir = Join-Path (Split-Path -Parent $scriptDir) (Join-Path 'database_updates' $Target)
$output = Join-Path $outputDir "${timestamp}_${suffix}.sql"
New-Item -ItemType Directory -Force -Path $outputDir | Out-Null

$files = @(Get-ChildItem -Path $scriptDir -Filter '*.sql' -File | Where-Object { $_.Name -notmatch '^\d{14}_(world|characters|logon)\.sql$' } | Sort-Object Name)
if ($files.Count -eq 0) { Write-Error "Error: no wip *.sql files in $scriptDir"; exit 1 }
$fileList = ($files | ForEach-Object { $_.Name }) -join ', '

$sb = New-Object System.Text.StringBuilder
[void]$sb.AppendLine("-- target: $Target")
[void]$sb.AppendLine("-- migration: ${timestamp}_${suffix}")
[void]$sb.AppendLine("-- generated: $generated")
[void]$sb.AppendLine("-- files: $fileList")
foreach ($f in $files) {
    [void]$sb.AppendLine('-- ==============================================')
    [void]$sb.AppendLine("-- FILE: $($f.Name)")
    [void]$sb.AppendLine('-- ==============================================')
    [void]$sb.AppendLine([System.IO.File]::ReadAllText($f.FullName))
}
[System.IO.File]::WriteAllText($output, $sb.ToString(), (New-Object System.Text.UTF8Encoding($false)))

$py = Get-Command python -ErrorAction SilentlyContinue
if (-not $py) { $py = Get-Command python3 -ErrorAction SilentlyContinue }
if ($py) {
    & $py.Source (Join-Path (Split-Path -Parent $scriptDir) 'check_update.py') $output
    if ($LASTEXITCODE -ne 0) {
        Remove-Item -LiteralPath $output -Force -ErrorAction SilentlyContinue
        Write-Error 'Error: generated migration failed check_update.py'
        exit 1
    }
} else {
    Write-Warning "python not found; check_update.py was not run on $output"
}
Write-Host "Created $output"
