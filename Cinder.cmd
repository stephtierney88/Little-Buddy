@echo off
setlocal EnableExtensions DisableDelayedExpansion
set "AURORA_PYTHON=%~dp0buddy\.venv\Scripts\python.exe"
if not exist "%AURORA_PYTHON%" (
    echo Run Setup.cmd once in the extracted folder, then reopen Cinder.
    pause
    exit /b 1
)
"%~dp0buddy\launch_cinder.cmd"
