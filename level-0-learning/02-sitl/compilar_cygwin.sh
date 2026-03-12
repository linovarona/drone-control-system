#!/bin/bash

# Script de compilación ArduPilot en Cygwin
echo "=========================================="
echo "Compilación ArduPilot SITL - Cygwin"
echo "=========================================="

# Configurar PATH para encontrar Python 3.11 de Windows
export PATH="/cygdrive/c/Python311:/cygdrive/c/Python311/Scripts:$PATH"
export PATH="/usr/local/bin:/usr/bin:$PATH"

# Verificar herramientas
echo "Python:"
python --version

echo "GCC:"
gcc --version | head -1

echo "G++:"
g++ --version | head -1

# Navegar al proyecto
cd /cygdrive/d/PrjSC#/DronNQN/drone-control-system/level-0-learning/02-sitl/ardupilot

# Limpiar build anterior si existe
if [ -d "build" ]; then
    echo "Limpiando build anterior..."
    rm -rf build/
fi

# Configurar
echo ""
echo "Configurando..."
python waf configure --board sitl

if [ $? -ne 0 ]; then
    echo "ERROR: Configuración falló"
    exit 1
fi

# Compilar
echo ""
echo "Compilando ArduCopter..."
python waf build --target bin/arducopter

if [ $? -eq 0 ]; then
    echo ""
    echo "=========================================="
    echo "COMPILACIÓN EXITOSA"
    echo "Binario en: build/sitl/bin/arducopter.exe"
    echo "=========================================="
else
    echo ""
    echo "ERROR: Compilación ArduCopter falló"
    exit 1
fi

echo ""
echo "Compilando ArduPlane..."
python waf build --target bin/arduplane

if [ $? -eq 0 ]; then
    echo ""
    echo "=========================================="
    echo "COMPILACIÓN EXITOSA"
    echo "Binario en: build/sitl/bin/arduplane.exe"
    echo "=========================================="
else
    echo ""
    echo "ERROR: Compilación ArduPlane falló"
    exit 1
fi