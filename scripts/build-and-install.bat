@echo off
echo ================================================
echo     Buduje LocalSend Silent (Twoja wersja)
echo ================================================

cd /d "%~dp0\.."

echo [1/4] Pobieram zależności...
fvm flutter pub get

echo [2/4] Buduje aplikację...
fvm flutter build windows --release

echo [3/4] Tworzę instalator (Inno Setup)...
iscc scripts\compile_windows_exe-inno.iss

echo [4/4] Gotowe! Uruchamiam instalator...
explorer "build\windows\installer\output"

echo.
echo ================================================
echo Instalator jest w folderze: build\windows\installer\output
echo Kliknij dwukrotnie plik .exe i zainstaluj.
echo ================================================
pause