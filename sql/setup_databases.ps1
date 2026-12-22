# SPDX-License-Identifier: GPL-2.0-or-later
# mcm-tortoise-vmangos-db: create/load the vmangos base, then apply missing
# database_updates/{world,character,auth} migrations in order.
# Databases: <prefix> (world), <prefix>_characters, <prefix>_logon, <prefix>_logs.
# Re-run skips base load when <prefix>.migrations is non-empty and applies only
# migrations whose timestamp is not yet in the target DB's migrations table.
$DbHost = ''
$Port = 0
$User = ''
$Password = ''
$Prefix = 'vmangos'
$MySQL = ''
$Help = $false
for ($i = 0; $i -lt $args.Count; $i++) {
    $a = [string]$args[$i]
    if ($a -in @('--host', '-DbHost', '-Host')) { $i++; $DbHost = [string]$args[$i] }
    elseif ($a -in @('--port', '-Port')) { $i++; $Port = [int]$args[$i] }
    elseif ($a -in @('--user', '-User')) { $i++; $User = [string]$args[$i] }
    elseif ($a -in @('--password', '-Password')) { $i++; $Password = [string]$args[$i] }
    elseif ($a -in @('--prefix', '-Prefix')) { $i++; $Prefix = [string]$args[$i] }
    elseif ($a -in @('--mysql', '-MySQL')) { $i++; $MySQL = [string]$args[$i] }
    elseif ($a -in @('--help', '-Help')) { $Help = $true }
    else { Write-Error "Error: unknown argument: $a"; exit 2 }
}
$ErrorActionPreference = 'Stop'
if ($Help) {
    Write-Host 'Usage: setup_databases.ps1 --host H --port P --user U --password PW --prefix PREFIX --mysql PATH'
    exit 0
}
$scriptDir = Split-Path -Parent $MyInvocation.MyCommand.Path
$createSql = Join-Path $scriptDir 'create_databases.sql'
$baseDir = Join-Path $scriptDir 'base'
$updatesDir = Join-Path $scriptDir 'database_updates'

if (-not $DbHost) { $DbHost = [Environment]::GetEnvironmentVariable('MYSQL_HOST') }
if ($Port -eq 0 -and [Environment]::GetEnvironmentVariable('MYSQL_PORT')) { $Port = [int][Environment]::GetEnvironmentVariable('MYSQL_PORT') }
if (-not $User) { $User = [Environment]::GetEnvironmentVariable('MYSQL_USER') }
if (-not $Password) { $Password = [Environment]::GetEnvironmentVariable('MYSQL_PASSWORD') }
if ($Prefix -eq 'vmangos' -and [Environment]::GetEnvironmentVariable('DB_PREFIX')) { $Prefix = [Environment]::GetEnvironmentVariable('DB_PREFIX') }
if (-not $MySQL) { $MySQL = [Environment]::GetEnvironmentVariable('MYSQL_BIN') }

if ($Prefix -notmatch '^[A-Za-z0-9_]+$') {
    Write-Error "Error: -Prefix must match [A-Za-z0-9_]+ (got '$Prefix')"
    exit 2
}
if (-not $MySQL) {
    $cmd = Get-Command mariadb -ErrorAction SilentlyContinue
    if (-not $cmd) { $cmd = Get-Command mysql -ErrorAction SilentlyContinue }
    if (-not $cmd) { Write-Error 'Error: neither mariadb nor mysql client was found in PATH (set -MySQL or MYSQL_BIN).'; exit 1 }
    $MySQL = $cmd.Source
}
if (-not (Test-Path -LiteralPath $createSql)) { Write-Error "Error: missing $createSql"; exit 1 }
if (-not (Get-ChildItem -Path $baseDir -Filter 'vmangos_world_*.sql' -File -ErrorAction SilentlyContinue)) {
    # The base is not stored in the repository: download the archive named in base.source (or take MCM_BASE_ARCHIVE) and verify it.
    $srcFile = Join-Path $scriptDir 'base.source'; $manifest = Join-Path $scriptDir 'base.manifest.tsv'
    if (-not ((Test-Path -LiteralPath $srcFile) -and (Test-Path -LiteralPath $manifest))) { Write-Error "Error: missing base directory $baseDir and no base.source / base.manifest.tsv"; exit 1 }
    $kv = @{}; Get-Content -LiteralPath $srcFile | ForEach-Object { if ($_ -match '^([a-z_0-9]+)=(.*)$') { $kv[$Matches[1]] = $Matches[2] } }
    $archive = $env:MCM_BASE_ARCHIVE; $tmp = $null
    if (-not $archive) {
        $tmp = [IO.Path]::GetTempFileName(); $archive = $tmp
        Write-Host "Downloading the vmangos base: $($kv['archive_url'])"
        try { [Net.ServicePointManager]::SecurityProtocol = [Net.SecurityProtocolType]::Tls12; Invoke-WebRequest -UseBasicParsing -Uri $kv['archive_url'] -OutFile $archive }
        catch { Remove-Item -LiteralPath $tmp -Force -ErrorAction SilentlyContinue; Write-Error "Error: download failed: $($kv['archive_url']) (set MCM_BASE_ARCHIVE=<file> for an offline machine)"; exit 1 }
    }
    $got = (Get-FileHash -LiteralPath $archive -Algorithm SHA256).Hash.ToLowerInvariant()
    if ($got -ne $kv['archive_sha256'].ToLowerInvariant()) { if ($tmp) { Remove-Item -LiteralPath $tmp -Force }; Write-Error "Error: SHA-256 of the base archive is $got, expected $($kv['archive_sha256'])"; exit 1 }
    & tar.exe -xzf $archive -C $scriptDir
    if ($LASTEXITCODE -ne 0) { Write-Error "Error: cannot extract $archive"; exit 1 }
    if ($tmp) { Remove-Item -LiteralPath $tmp -Force }
    $bad = 0
    Import-Csv -LiteralPath $manifest -Delimiter "`t" | ForEach-Object {
        $f = Join-Path $scriptDir ($_.file -replace '^sql/', '')
        if ((Get-FileHash -LiteralPath $f -Algorithm SHA256).Hash.ToLowerInvariant() -ne $_.sha256.ToLowerInvariant()) { Write-Host "Error: base file differs from the manifest: $($_.file)"; $bad = 1 }
    }
    if ($bad) { exit 1 }
}

$worldDb = $Prefix
$charDb = "${Prefix}_characters"
$logonDb = "${Prefix}_logon"
$logsDb = "${Prefix}_logs"

$mysqlArgs = @()
if ($DbHost) { $mysqlArgs += @('-h', $DbHost) }
if ($Port -gt 0) { $mysqlArgs += @('-P', [string]$Port) }
if ($User) { $mysqlArgs += @('-u', $User) }
if ($Password) { $env:MYSQL_PWD = $Password }
else { Remove-Item Env:MYSQL_PWD -ErrorAction SilentlyContinue }

function Invoke-SqlFile([string]$db, [string]$file, [string]$label) {
    if (-not (Test-Path -LiteralPath $file)) { throw "Error: missing file $file" }
    if ($db) { Write-Host "Importing ${label} into ${db}..." } else { Write-Host "Importing ${label}..." }
    $argList = @($mysqlArgs)
    if ($db) { $argList += $db }
    $pArgs = @{
        FilePath = $MySQL
        ArgumentList = $argList
        RedirectStandardInput = $file
        NoNewWindow = $true
        PassThru = $true
        Wait = $true
    }
    $p = Start-Process @pArgs
    if ($p.ExitCode -ne 0) { throw "Error: failed to apply $label ($file) to database $(if ($db) { $db } else { 'server' }) (exit $($p.ExitCode))." }
}

function Invoke-Scalar([string]$sql) {
    $out = & $MySQL @mysqlArgs -N -B -e $sql 2>$null
    if ($LASTEXITCODE -ne 0) { return '' }
    return ([string]$out).Trim()
}

function Test-BaseLoaded {
    $n = Invoke-Scalar "SELECT COUNT(*) FROM information_schema.tables WHERE table_schema='${worldDb}' AND table_name='migrations'"
    if ($n -ne '1') { return $false }
    $n = Invoke-Scalar "SELECT COUNT(*) FROM ``${worldDb}``.migrations"
    return ($n -match '^[0-9]+$' -and [int]$n -gt 0)
}

function Test-MigrationApplied([string]$db, [string]$ts) {
    $n = Invoke-Scalar "SELECT COUNT(*) FROM ``${db}``.migrations WHERE id='${ts}'"
    return ($n -match '^[0-9]+$' -and [int]$n -gt 0)
}

function Add-MigrationRecord([string]$db, [string]$ts) {
    $out = & $MySQL @mysqlArgs $db -e "INSERT IGNORE INTO migrations (id) VALUES ('${ts}')" 2>&1
    if ($LASTEXITCODE -ne 0) { throw "Error: applied migration ${ts} to ${db} but failed to record it in migrations: $out" }
}

function Invoke-Updates([string]$sub, [string]$db) {
    $dir = Join-Path $updatesDir $sub
    if (-not (Test-Path -LiteralPath $dir)) { return }
    Get-ChildItem -Path $dir -Filter '*.sql' -File | Sort-Object Name | ForEach-Object {
        $base = $_.Name
        $ts = ($base -split '_')[0]
        if ($ts -notmatch '^[0-9]{14}$') { throw "Error: migration $($_.FullName) lacks a YYYYMMDDHHMMSS_ prefix; not applied." }
        if (Test-MigrationApplied $db $ts) {
            Write-Host "Skipping $sub/$base (migration $ts already applied in $db)."
        } else {
            Write-Host "Applying $sub/$base to $db..."
            Invoke-SqlFile $db $_.FullName "database_updates/$sub/$base"
            Add-MigrationRecord $db $ts
        }
    }
}

Write-Host "Using database client: $MySQL"
if (Test-BaseLoaded) {
    Write-Host "Base already present in ${worldDb} (migrations table non-empty); skipping create/base load."
} else {
    $temp = [System.IO.Path]::GetTempFileName() + '.sql'
    try {
        $sql = [System.IO.File]::ReadAllText($createSql)
        $sql = $sql.Replace('`vmangos_characters`', "``${charDb}``")
        $sql = $sql.Replace('`vmangos_logon`', "``${logonDb}``")
        $sql = $sql.Replace('`vmangos_logs`', "``${logsDb}``")
        $sql = $sql.Replace('`vmangos`', "``${worldDb}``")
        [System.IO.File]::WriteAllText($temp, $sql, (New-Object System.Text.UTF8Encoding($false)))
        Invoke-SqlFile '' $temp "create_databases.sql (prefix ${Prefix})"
    } finally {
        Remove-Item -LiteralPath $temp -Force -ErrorAction SilentlyContinue
    }
    $worldFiles = Get-ChildItem -Path $baseDir -Filter 'vmangos_world_*.sql' -File | Sort-Object Name
    if ($worldFiles.Count -eq 0) { throw "Error: no vmangos_world_*.sql base files in $baseDir" }
    foreach ($f in $worldFiles) { Invoke-SqlFile $worldDb $f.FullName "base/$($f.Name)" }
    foreach ($pair in @(@($charDb, 'vmangos_characters.sql'), @($logonDb, 'vmangos_logon.sql'), @($logsDb, 'vmangos_logs.sql'))) {
        Invoke-SqlFile $pair[0] (Join-Path $baseDir $pair[1]) "base/$($pair[1])"
    }
}

if (-not (Test-Path -LiteralPath $updatesDir)) { throw "Error: missing database_updates directory $updatesDir" }
Invoke-Updates 'world' $worldDb
Invoke-Updates 'character' $charDb
Invoke-Updates 'auth' $logonDb

Write-Host "All databases ready (${worldDb}, ${charDb}, ${logonDb}, ${logsDb})."
exit 0
