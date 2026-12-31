@echo off
setlocal EnableExtensions DisableDelayedExpansion
if exist "%~dp0buddy\.venv\Scripts\python.exe" set "AURORA_PYTHON=%~dp0buddy\.venv\Scripts\python.exe"
"%~dp0buddy\launch_little_buddy.cmd" %*
