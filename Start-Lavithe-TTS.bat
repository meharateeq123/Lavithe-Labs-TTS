@echo off
cd /d "%~dp0"

rem Already running? Just open the page.
curl.exe -s -f -o NUL --max-time 2 http://localhost:8000
if not errorlevel 1 goto open

rem Everything (Python, model, voices) lives inside this folder, so it can be copied to another PC.
set "HF_HOME=%~dp0cache\huggingface"
set "HF_HUB_DISABLE_SYMLINKS=1"
set "HF_HUB_DISABLE_TELEMETRY=1"
set "PYTHONNOUSERSITE=1"
if exist "cache\ready.txt" set "HF_HUB_OFFLINE=1"

echo Starting Lavithe Labs TTS server...
start "Lavithe Labs TTS - server" /min cmd /k "set USERPROFILE=cache\home&& python\python.exe -m pocket_tts serve"

echo Loading the model, please wait...
set /a tries=0
:wait
curl.exe -s -f -o NUL --max-time 2 http://localhost:8000
if not errorlevel 1 goto open
set /a tries+=1
if %tries% geq 180 goto failed
ping -n 2 127.0.0.1 >NUL
goto wait

:open
start "" http://localhost:8000
exit /b 0

:failed
echo.
echo Server did not start. Check the "Lavithe Labs TTS - server" window for errors.
pause
exit /b 1
