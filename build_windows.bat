@echo off
setlocal

cd /d "%~dp0"

echo Installing build requirements...
py -m pip install --upgrade pip
if errorlevel 1 goto failed

py -m pip install -r requirements.txt pyinstaller
if errorlevel 1 goto failed

echo.
echo Building PDF Number Editor.exe...
py -m PyInstaller ^
  --clean ^
  --noconfirm ^
  --onefile ^
  --name "PDF Number Editor" ^
  app.py
if errorlevel 1 goto failed

echo.
echo Done.
echo Your EXE is here:
echo %cd%\dist\PDF Number Editor.exe
pause
exit /b 0

:failed
echo.
echo Build failed. Check the error above.
pause
exit /b 1
