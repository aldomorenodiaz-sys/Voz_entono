@echo off
chcp 65001 >nul
setlocal
title Voz en Tono - Generar APK
cd /d "%~dp0"

rem Busca la ruta completa de flutter.bat (PATH) o usa C:\src\flutter como respaldo.
rem Hace falta la ruta completa: con solo "flutter" no encuentra su propia carpeta.
set "FLUTTER="
for /f "delims=" %%i in ('where flutter.bat 2^>nul') do if not defined FLUTTER set "FLUTTER=%%i"
if not defined FLUTTER set "FLUTTER=C:\src\flutter\bin\flutter.bat"
if not exist "%FLUTTER%" (
  echo No se encontro Flutter. Instala Flutter o ajusta la ruta en este archivo.
  goto :error
)

echo.
echo ==========================================
echo   Voz en Tono - Generando APK (release)
echo ==========================================
echo.

call "%FLUTTER%" pub get || goto :error
call "%FLUTTER%" build apk --release || goto :error

if not exist "dist" mkdir "dist"
copy /Y "build\app\outputs\flutter-apk\app-release.apk" "dist\VozEnTono.apk" >nul || goto :error

echo.
echo ==========================================
echo   Listo. Tu APK esta en:
echo   %cd%\dist\VozEnTono.apk
echo ==========================================
echo.
explorer "dist"
pause
exit /b 0

:error
echo.
echo Hubo un error al generar el APK. Revisa los mensajes de arriba.
pause
exit /b 1
