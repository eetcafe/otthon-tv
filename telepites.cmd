@echo off
chcp 65001 >nul
title Android TV Launcher Telepito

set "APK_NAME=app-debug.apk"
if not exist "%APK_NAME%" (
    set /p APK_NAME="Add meg az APK fajl nevet (pl. app-debug.apk): "
)

set /p TV_IP="Add meg a TV IP-cimet (pl. 192.168.1.50): "
if "%TV_IP%"=="" (
    echo Hiba: nem adtal meg IP-cimet.
    pause
    exit /b 1
)

echo Csatlakozas a TV-hez (%TV_IP%:5555)...
adb connect %TV_IP%:5555
echo Fogadd el az engedelykerest a TV kepernyojen, majd nyomj egy gombot...
pause >nul

echo APK telepitese (%APK_NAME%)...
adb -s %TV_IP%:5555 install -r "%APK_NAME%"

echo Alapertelmezett launcher beallitasa...
adb -s %TV_IP%:5555 shell cmd package set-home-activity com.example.tvlauncher/.MainActivity

echo Kesz!
pause
