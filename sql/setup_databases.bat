@echo off
setlocal enabledelayedexpansion

set "SCRIPT_DIR=%~dp0"
set "CREATE_SQL=%SCRIPT_DIR%create_databases.sql"
set "BASE_DIR=%SCRIPT_DIR%base"
set "UPDATES_DIR=%SCRIPT_DIR%database_updates"

if not "%MYSQL_BIN%"=="" goto have_mysql
where mariadb >nul 2>nul
if %ERRORLEVEL% equ 0 (
  set "MYSQL_BIN=mariadb"
) else (
  where mysql >nul 2>nul
  if %ERRORLEVEL% equ 0 set "MYSQL_BIN=mysql"
)
if "%MYSQL_BIN%"=="" (
  echo Error: neither mariadb nor mysql client was found in PATH ^(set MYSQL_BIN^).
  exit /b 1
)
:have_mysql

set "MYSQL_ARGS="
if not "%MYSQL_HOST%"=="" set "MYSQL_ARGS=%MYSQL_ARGS% -h%MYSQL_HOST%"
if not "%MYSQL_PORT%"=="" set "MYSQL_ARGS=%MYSQL_ARGS% -P%MYSQL_PORT%"
if not "%MYSQL_USER%"=="" set "MYSQL_ARGS=%MYSQL_ARGS% -u%MYSQL_USER%"
if not "%MYSQL_PASSWORD%"=="" set "MYSQL_PWD=%MYSQL_PASSWORD%"

if not exist "%CREATE_SQL%" (
  echo Error: missing "%CREATE_SQL%"
  exit /b 1
)
echo Using database client: %MYSQL_BIN%
echo Importing create_databases.sql...
"%MYSQL_BIN%" %MYSQL_ARGS% < "%CREATE_SQL%"
if errorlevel 1 exit /b 1

if not exist "%BASE_DIR%\" (
  echo Error: missing base directory "%BASE_DIR%"
  exit /b 1
)

for %%F in ("%BASE_DIR%\vmangos_world_*.sql") do (
  echo Importing %%~nxF into vmangos_world...
  "%MYSQL_BIN%" %MYSQL_ARGS% vmangos_world < "%%F"
  if errorlevel 1 exit /b 1
)
for %%P in ("vmangos_characters:vmangos_characters.sql" "vmangos_logon:vmangos_logon.sql" "vmangos_logs:vmangos_logs.sql") do (
  for /f "tokens=1,2 delims=:" %%A in ("%%~P") do (
    if not exist "%BASE_DIR%\%%B" (
      echo Error: missing "%BASE_DIR%\%%B"
      exit /b 1
    )
    echo Importing %%B into %%A...
    "%MYSQL_BIN%" %MYSQL_ARGS% %%A < "%BASE_DIR%\%%B"
    if errorlevel 1 exit /b 1
  )
)

if not exist "%UPDATES_DIR%\" (
  echo Error: missing database_updates directory.
  exit /b 1
)
set "APPLIED=0"
for %%P in ("world:vmangos_world" "character:vmangos_characters" "auth:vmangos_logon") do (
  for /f "tokens=1,2 delims=:" %%A in ("%%~P") do (
    if exist "%UPDATES_DIR%\%%A\" (
      for %%F in ("%UPDATES_DIR%\%%A\*.sql") do (
        echo Importing %%A/%%~nxF into %%B...
        "%MYSQL_BIN%" %MYSQL_ARGS% %%B < "%%F"
        if errorlevel 1 exit /b 1
        set /a APPLIED+=1
      )
    )
  )
)

echo All SQL files imported successfully (%APPLIED% update files).
exit /b 0
