@echo off
setlocal
cd /d "%~dp0"
echo.
echo  FIELDWELL - Local Development Server
echo  -----------------------------------
echo  Keep this window open while using the app.
echo  On this PC, open http://localhost:8000
 echo.
where py >nul 2>nul
if %errorlevel%==0 (
  start "Fieldwell" http://localhost:8000
  py -m http.server 8000
) else (
  where python >nul 2>nul
  if %errorlevel%==0 (
    start "Fieldwell" http://localhost:8000
    python -m http.server 8000
  ) else (
    echo Python was not found. Install Python 3, then try again.
    pause
  )
)
endlocal
