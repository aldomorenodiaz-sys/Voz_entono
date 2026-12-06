@echo off
chcp 65001 >nul
setlocal
title Voz en Tono - Generar APK
cd /d "%~dp0"

rem Usa flutter del PATH o, si no esta, la instalacion en C:\src\flutter
set "FLUTTER=flutter"
where flutter >nul 2>nul || set "FLUTTER=C:\src\flutter\bin\flutter.bat"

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
