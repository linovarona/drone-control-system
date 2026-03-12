@echo off
echo ==========================================
echo Entorno Drone Control Neuquen
echo ==========================================

:: Usar Python 3.11 nativo
set PATH=C:\Users\Yo\AppData\Local\Programs\Python\Python311;C:\Users\Yo\AppData\Local\Programs\Python\Python311\Scripts;%PATH%

:: Agregar Cygwin al final (solo para gcc/make)
set PATH=%PATH%;C:\cygwin64\bin

:: Variables de entorno
set ARDUPILOT_HOME=D:\PrjSC#\DronNQN\drone-control-system\level-0-learning\02-sitl\ardupilot

echo.
echo Python activo:
python --version
echo.
echo MAVProxy:
mavproxy.py --version 2>nul && echo [OK] || echo [NO ENCONTRADO]
echo.
echo Cygwin gcc:
gcc --version 2>nul | findstr "gcc" && echo [OK] || echo [NO ENCONTRADO]
echo.
echo ==========================================
echo Comandos disponibles:
echo   python waf configure --board sitl
echo   python waf build --target bin/arducopter
echo   mavproxy.py --master=tcp:127.0.0.1:5760
echo ==========================================