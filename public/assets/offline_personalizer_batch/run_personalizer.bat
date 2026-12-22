@echo off
setlocal DisableDelayedExpansion

set "SCRIPT_URL=https://itis.swiss/assets/wheels/Personalizer/orchestrator_windows.zip"
set "TEMP_DIR=%TEMP%\personalizer-%RANDOM%-%RANDOM%"
set "TEMP_ARCHIVE=%TEMP_DIR%\orchestrator.zip"
set "TEMP_SCRIPT=%TEMP_DIR%\orchestrator.bat"

mkdir "%TEMP_DIR%" || exit /b 1
curl --fail --silent --show-error --location -H "Cache-Control: no-cache" --output "%TEMP_ARCHIVE%" "%SCRIPT_URL%"
if errorlevel 1 (
    echo ERROR: Could not download the personalizer launcher. 1>&2
    set "EXIT_CODE=1"
    goto cleanup
)

"%SystemRoot%\System32\WindowsPowerShell\v1.0\powershell.exe" -NoProfile -NonInteractive -Command "$ErrorActionPreference = 'Stop'; Expand-Archive -LiteralPath $env:TEMP_ARCHIVE -DestinationPath $env:TEMP_DIR; if (-not (Test-Path -LiteralPath $env:TEMP_SCRIPT -PathType Leaf)) { throw 'The archive must contain orchestrator.bat at its root.' }"
if errorlevel 1 (
    echo ERROR: Could not extract the Personalizer launcher archive. 1>&2
    set "EXIT_CODE=1"
    goto cleanup
)

rem The archived batch file may use LF, which cmd can mishandle when resolving labels.
"%SystemRoot%\System32\WindowsPowerShell\v1.0\powershell.exe" -NoProfile -NonInteractive -Command "$ErrorActionPreference = 'Stop'; $path = $env:TEMP_SCRIPT; $text = [IO.File]::ReadAllText($path); [IO.File]::WriteAllText($path, ($text -replace '\r\n?|\n', [Environment]::NewLine))"
if errorlevel 1 (
    echo ERROR: Could not prepare the downloaded Personalizer launcher for cmd.exe. 1>&2
    set "EXIT_CODE=1"
    goto cleanup
)

call "%TEMP_SCRIPT%" %*
set "EXIT_CODE=%ERRORLEVEL%"

:cleanup
rmdir /s /q "%TEMP_DIR%"
exit /b %EXIT_CODE%
