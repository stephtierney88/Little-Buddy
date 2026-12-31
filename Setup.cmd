@echo off
setlocal EnableExtensions DisableDelayedExpansion
cd /d "%~dp0" || exit /b 1
echo.
echo Little Buddy for Windows
echo This creates buddy\.venv here and installs the three 2D Python requirements.
echo No sign-in, Chrome, model or administrator access is needed.
echo.
set "ENV=buddy\.venv"
set "PY=%ENV%\Scripts\python.exe"
if exist "%PY%" goto verify
if exist "%ENV%" (
    echo The environment folder exists but appears incomplete.
    echo Keep it and try a fresh extraction in a new directory.
    goto failed
)
if defined AURORA_PYTHON (
    if exist "%AURORA_PYTHON%" (
        "%AURORA_PYTHON%" -I -B -c "import sys, tkinter; sys.exit(sys.version_info[:2] not in [(3,11),(3,12)])" >nul 2>&1
        if not errorlevel 1 goto provided
    )
)
py -3.12 -I -B -c "import sys, tkinter; sys.exit(sys.version_info[:2] != (3,12))" >nul 2>&1
if not errorlevel 1 goto p312
py -3.11 -I -B -c "import sys, tkinter; sys.exit(sys.version_info[:2] != (3,11))" >nul 2>&1
if not errorlevel 1 goto p311
python -I -B -c "import sys, tkinter; sys.exit(sys.version_info[:2] not in [(3,11),(3,12)])" >nul 2>&1
if not errorlevel 1 goto path
echo Install Python 3.12 or 3.11 for Windows with Tcl/Tk and pip from python.org.
echo Run Setup.cmd again. The browser demo also works without Python.
goto failed
:provided
"%AURORA_PYTHON%" -I -B -m venv "%ENV%"
goto created
:p312
py -3.12 -I -B -m venv "%ENV%"
goto created
:p311
py -3.11 -I -B -m venv "%ENV%"
goto created
:path
python -I -B -m venv "%ENV%"
:created
if errorlevel 1 goto failed
:verify
"%PY%" -I -B -c "import sys, tkinter, pathlib; sys.exit(sys.prefix == sys.base_prefix or sys.version_info[:2] not in [(3,11),(3,12)] or pathlib.Path(sys.prefix).resolve()!=pathlib.Path('buddy/.venv').resolve())"
if errorlevel 1 goto failed
"%PY%" -I -B -m pip --disable-pip-version-check install --only-binary=:all: -r "buddy\requirements-little-buddy.txt"
if errorlevel 1 goto failed
"%PY%" -I -B "examples\check.py"
if errorlevel 1 goto failed
echo.
echo Ready. Open Cinder.cmd and choose Show, then Route and Stream.
if /i not "%~1"=="--no-pause" pause
exit /b 0
:failed
echo.
echo Setup stopped. See START_HERE.html for help. Nothing was launched.
if /i not "%~1"=="--no-pause" pause
exit /b 1
