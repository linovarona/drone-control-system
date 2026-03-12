Kimi: Entendido. Genero el procedimiento ultra-detallado para la **Tarea 0.1.2: Instalar ArduPilot SITL (simulador gratuito)** en formato Markdown, optimizado para trabajo **offline** en Windows 10.

---

# PROCEDIMIENTO-TAREA-0.1.2.md

**Proyecto:** Drone Control System Neuqu谷n (U-space/USSP)  
**Nivel:** 0 "Hello Drone"  
**Fase:** 0.1 - Laboratorio Personal  
**Tarea:** 0.1.2 - Instalar ArduPilot SITL (simulador gratuito)  
**Prioridad:** P0 (Bloqueante)  
**Dificultad:** ?? Medio  
**Entorno:** Windows 10 (Offline/Online mixto)  
**Duraci車n estimada:** 2-4 horas (depende de velocidad de descarga)

---

## ?? PREPARACI車N PARA TRABAJO OFFLINE

> **CR赤TICO:** Esta tarea requiere conexi車n inicial para descargar. Una vez completada, todo funciona offline.

### Fase 0: Descargas Previas (Requiere Internet)

**Paso 0.1: Crear carpeta de descargas offline**

```powershell
# Abrir PowerShell como Administrador
# Crear estructura de descargas
mkdir C:\drones-offline\descargas
mkdir C:\drones-offline\descargas\git
mkdir C:\drones-offline\descargas\python
mkdir C:\drones-offline\descargas\ardupilot
mkdir C:\drones-offline\descargas\cygwin
mkdir C:\drones-offline\descargas\mavproxy
```

**Qu谷 hace:** Crea 芍rbol de directorios para organizar todos los instaladores necesarios antes de perder conexi車n.

---

**Paso 0.2: Descargar Git para Windows (64-bit)**

```powershell
# Comando para descargar (ejecutar en PowerShell con internet)
Invoke-WebRequest -Uri "https://github.com/git-for-windows/git/releases/download/v2.43.0.windows.1/Git-2.43.0-64-bit.exe" -OutFile "C:\drones-offline\descargas\git\Git-2.43.0-64-bit.exe"
```

**Qu谷 hace:** Descarga Git 2.43.0 (迆ltima versi車n estable compatible con ArduPilot).

**Verificaci車n:**
```powershell
# Verificar que el archivo existe
Get-Item "C:\drones-offline\descargas\git\Git-2.43.0-64-bit.exe"
# Debe mostrar: Git-2.43.0-64-bit.exe   60MB aprox
```

**Si falla esto, intenta esto otro:**
- Descarga manual: https://git-scm.com/download/win
- Guardar en: `C:\drones-offline\descargas\git\`

---

**Paso 0.3: Descargar Python 3.11 (versi車n recomendada por ArduPilot)**

```powershell
# Descargar Python 3.11.7 (64-bit)
Invoke-WebRequest -Uri "https://www.python.org/ftp/python/3.11.7/python-3.11.7-amd64.exe" -OutFile "C:\drones-offline\descargas\python\python-3.11.7-amd64.exe"
```

**Qu谷 hace:** Descarga Python 3.11.7 (迆ltima versi車n testeada con ArduPilot SITL).

**Verificaci車n:**
```powershell
Get-Item "C:\drones-offline\descargas\python\python-3.11.7-amd64.exe"
# Tama?o esperado: ~24MB
```

**Si falla esto, intenta esto otro:**
- Descarga manual: https://www.python.org/downloads/release/python-3117/
- Seleccionar: "Windows installer (64-bit)"

---

**Paso 0.4: Descargar Cygwin (requerido por ArduPilot en Windows)**

```powershell
# Descargar instalador Cygwin
Invoke-WebRequest -Uri "https://cygwin.com/setup-x86_64.exe" -OutFile "C:\drones-offline\descargas\cygwin\setup-x86_64.exe"
```

**Qu谷 hace:** Descarga el instalador base de Cygwin (proporciona entorno Linux-like en Windows).

**Verificaci車n:**
```powershell
Get-Item "C:\drones-offline\descargas\cygwin\setup-x86_64.exe"
```

**Si falla esto, intenta esto otro:**
- Descarga manual: https://cygwin.com/install.html
- Guardar en carpeta cygwin

---

**Paso 0.5: Descargar paquetes Cygwin offline**

```powershell
# Crear directorio para paquetes Cygwin
mkdir C:\drones-offline\descargas\cygwin\packages

# Descargar paquetes necesarios (esto requiere internet)
# NOTA: Este comando descarga los paquetes para instalaci車n offline posterior
C:\drones-offline\descargas\cygwin\setup-x86_64.exe --quiet-mode --download --local-package-dir C:\drones-offline\descargas\cygwin\packages --site http://cygwin.mirror.constant.com --packages gcc-core,gcc-g++,make,gdb,libgcc1,libgccpp1,libstdc++6,python3,python3-pip,python3-devel,git,wget,curl,ncurses,libffi-devel,libopenssl-devel,zlib-devel
```

**Qu谷 hace:** Descarga todos los paquetes Cygwin necesarios para compilar ArduPilot, guard芍ndolos localmente para instalaci車n offline.

**Verificaci車n:**
```powershell
# Verificar que se descargaron paquetes
Get-ChildItem C:\drones-offline\descargas\cygwin\packages | Measure-Object
# Debe mostrar: Count: 50+ archivos .tar.xz
```

**Si falla esto, intenta esto otro:**
- Usar mirror alternativo: `--site http://mirror.aarnet.edu.au/pub/sourceware/cygwin/`
- Descargar manualmente desde: https://cygwin.com/packages/package_list.html
- Paquetes m赤nimos requeridos: `gcc-core`, `gcc-g++`, `make`, `python3`, `git`

---

**Paso 0.6: Clonar repositorio ArduPilot (con subm車dulos)**

```powershell
# Crear directorio para c車digo fuente
mkdir C:\drones-offline\ardupilot-source
cd C:\drones-offline\ardupilot-source

# Clonar repositorio principal (conexi車n requerida)
git clone --recursive https://github.com/ArduPilot/ardupilot.git
```

**Qu谷 hace:** Descarga el c車digo fuente completo de ArduPilot (~2GB incluyendo subm車dulos).

**Verificaci車n:**
```powershell
# Verificar estructura clonada
cd C:\drones-offline\ardupilot-source\ardupilot
dir
# Debe mostrar: libraries/, Tools/, ArduCopter/, ArduPlane/, etc.
```

**Si falla esto, intenta esto otro:**
- Descarga manual ZIP: https://github.com/ArduPilot/ardupilot/archive/refs/heads/master.zip
- Descomprimir en `C:\drones-offline\ardupilot-source\ardupilot\`
- **IMPORTANTE:** Los subm車dulos no se incluyen en ZIP, se necesitar芍n descargar manualmente desde:
  - https://github.com/ArduPilot/mavlink (guardar en `modules/mavlink/`)
  - https://github.com/ArduPilot/uavcan (guardar en `modules/uavcan/`)

---

**Paso 0.7: Descargar dependencias Python (para instalaci車n offline)**

```powershell
# Crear directorio para paquetes Python
mkdir C:\drones-offline\descargas\python-packages
cd C:\drones-offline\descargas\python-packages

# Descargar paquetes necesarios (requiere Python instalado temporalmente)
# Si no tienes Python a迆n, inst芍lalo primero temporalmente
python -m pip download pymavlink
python -m pip download MAVProxy
python -m pip download dronekit
python -m pip download pyserial
python -m pip download future
python -m pip download lxml
python -m pip download wxPython
```

**Qu谷 hace:** Descarga todos los paquetes Python necesarios como archivos `.whl` para instalaci車n offline posterior.

**Verificaci車n:**
```powershell
Get-ChildItem C:\drones-offline\descargas\python-packages
# Debe mostrar: pymavlink-*.whl, MAVProxy-*.whl, etc.
```

**Si falla esto, intenta esto otro:**
- Descargar manualmente desde: https://pypi.org/project/pymavlink/#files
- Descargar desde: https://pypi.org/project/MAVProxy/#files
- Seleccionar versi車n `cp311` (para Python 3.11) y `win_amd64` (64-bit)

---

**Paso 0.8: Descargar Mission Planner (opcional pero recomendado)**

```powershell
# Descargar Mission Planner (interfaz gr芍fica para SITL)
Invoke-WebRequest -Uri "https://firmware.ardupilot.org/Tools/MissionPlanner/MissionPlanner-latest.zip" -OutFile "C:\drones-offline\descargas\MissionPlanner-latest.zip"
```

**Qu谷 hace:** Descarga Mission Planner (ground control station con soporte SITL integrado).

**Verificaci車n:**
```powershell
Get-Item "C:\drones-offline\descargas\MissionPlanner-latest.zip"
# Tama?o: ~100MB
```

**Si falla esto, intenta esto otro:**
- Descarga manual: https://ardupilot.org/planner/docs/mission-planner-installation.html

---

## ?? INSTALACI車N OFFLINE (Sin Internet)

> **A partir de aqu赤, puedes desconectar internet y trabajar solo con los archivos descargados.**

### Fase 1: Instalaci車n Base

**Paso 1.1: Instalar Git**

```powershell
# Ejecutar instalador descargado (offline)
C:\drones-offline\descargas\git\Git-2.43.0-64-bit.exe
```

**Qu谷 hace:** Lanza el instalador de Git. Configuraci車n recomendada:
- **Componentes:** Dejar seleccionados por defecto
- **Editor:** Seleccionar "Use Vim" o "Use Notepad++" si lo tienes
- **PATH:** Seleccionar "Git from the command line and also from 3rd-party software"
- **HTTPS:** Seleccionar "Use the OpenSSL library"
- **Line endings:** Seleccionar "Checkout Windows-style, commit Unix-style line endings"

**Verificaci車n post-instalaci車n:**
```powershell
# Cerrar y reabrir PowerShell
git --version
# Debe mostrar: git version 2.43.0.windows.1
```

**Si falla esto, intenta esto otro:**
- Verificar que el archivo no est芍 corrupto: `Get-FileHash C:\drones-offline\descargas\git\Git-2.43.0-64-bit.exe -Algorithm SHA256`
- Hash esperado: (comparar con hash publicado en GitHub releases)

---

**Paso 1.2: Instalar Python 3.11**

```powershell
# Ejecutar instalador Python (offline)
C:\drones-offline\descargas\python\python-3.11.7-amd64.exe
```

**Qu谷 hace:** Lanza instalador Python. **CONFIGURACI車N CR赤TICA:**
- ? **MARCAR:** "Add Python 3.11 to PATH" (casilla al inicio)
- ? **MARCAR:** "Install for all users"
- ? **MARCAR:** "Associate files with Python"
- ? **MARCAR:** "Create shortcuts for installed applications"
- ? **MARCAR:** "Add Python to environment variables"
- ? **MARCAR:** "Precompile standard library" (tarda m芍s pero mejora performance)

**Verificaci車n post-instalaci車n:**
```powershell
# Cerrar y reabrir PowerShell
python --version
# Debe mostrar: Python 3.11.7

# Verificar pip
pip --version
# Debe mostrar: pip 23.x from ...
```

**Si falla esto, intenta esto otro:**
- Si `python` no se reconoce: `D:\PrjSC#\DronNQN\AppData\Local\Programs\Python\Python311\python.exe --version`
- Agregar manualmente al PATH: 
  ```powershell
  [Environment]::SetEnvironmentVariable("Path", $env:Path + ";D:\PrjSC#\DronNQN\AppData\Local\Programs\Python\Python311;D:\PrjSC#\DronNQN\AppData\Local\Programs\Python\Python311\Scripts", "User")
  ```

---

**Paso 1.3: Instalar Cygwin (offline con paquetes locales)**

```powershell
# Ejecutar instalador Cygwin en modo offline
C:\drones-offline\descargas\cygwin\setup-x86_64.exe --quiet-mode --local-install --local-package-dir C:\drones-offline\descargas\cygwin\packages --root C:\cygwin64 --packages gcc-core,gcc-g++,make,gdb,python3,python3-pip,git,wget,curl,ncurses
```

**Qu谷 hace:** Instala Cygwin y compiladores desde los paquetes descargados localmente (sin necesidad de internet).

**Verificaci車n post-instalaci車n:**
```powershell
# Verificar instalaci車n Cygwin
C:\cygwin64\bin\gcc --version
# Debe mostrar: gcc (GCC) 11.x.x

C:\cygwin64\bin\python3 --version
# Debe mostrar: Python 3.9.x (la versi車n incluida en Cygwin)
```

**Si falla esto, intenta esto otro:**
- Instalaci車n manual GUI: Ejecutar `setup-x86_64.exe` sin par芍metros
- Seleccionar "Install from Local Directory"
- Elegir: `C:\drones-offline\descargas\cygwin\packages` como fuente
- Elegir: `C:\cygwin64` como destino
- En selecci車n de paquetes, buscar y marcar:
  - Devel ↙ gcc-core, gcc-g++, make, gdb
  - Python ↙ python3, python3-pip
  - Net ↙ curl, wget

---

### Fase 2: Configuraci車n ArduPilot

**Paso 2.1: Mover c車digo fuente ArduPilot a ubicaci車n final**

```powershell
# Copiar c車digo fuente descargado a ubicaci車n de trabajo
xcopy /E /I C:\drones-offline\ardupilot-source\ardupilot D:\PrjSC#\DronNQN\drone-control-system\level-0-learning\02-sitl\ardupilot
```

**Qu谷 hace:** Copia el repositorio ArduPilot clonado previamente a la estructura del proyecto.

**Verificaci車n:**
```powershell
cd D:\PrjSC#\DronNQN\drone-control-system\level-0-learning\02-sitl\ardupilot
dir
# Debe mostrar: libraries/, Tools/, ArduCopter/, waf, wscript, etc.
```

**Si falla esto, intenta esto otro:**
- Usar copia manual con Explorador de Windows
- Verificar que no hay archivos bloqueados: clic derecho ↙ Propiedades ↙ Desbloquear (si aparece)

---

**Paso 2.2: Configurar variables de entorno para Cygwin**

```powershell
# Agregar Cygwin al PATH del sistema
[Environment]::SetEnvironmentVariable("Path", "C:\cygwin64\bin;" + $env:Path, "User")

# Crear variable CYGWIN_HOME
[Environment]::SetEnvironmentVariable("CYGWIN_HOME", "C:\cygwin64", "User")

# Crear variable ARDUPILOT_HOME
[Environment]::SetEnvironmentVariable("ARDUPILOT_HOME", "D:\PrjSC#\DronNQN\drone-control-system\level-0-learning\02-sitl\ardupilot", "User")
```

**Qu谷 hace:** Configura variables de entorno para que Windows encuentre herramientas Cygwin y ArduPilot.

**Verificaci車n:**
```powershell
# Cerrar y reabrir PowerShell
$env:Path -split ";" | Select-String "cygwin"
# Debe mostrar: C:\cygwin64\bin

$env:CYGWIN_HOME
# Debe mostrar: C:\cygwin64
```

---

**Paso 2.3: Instalar dependencias Python (offline)**

```powershell
# Instalar paquetes Python desde archivos descargados
cd C:\drones-offline\descargas\python-packages

# Instalar uno por uno (o todos)
pip install --no-index --find-links=C:\drones-offline\descargas\python-packages pymavlink
pip install --no-index --find-links=C:\drones-offline\descargas\python-packages MAVProxy
pip install --no-index --find-links=C:\drones-offline\descargas\python-packages dronekit
pip install --no-index --find-links=C:\drones-offline\descargas\python-packages pyserial
pip install --no-index --find-links=C:\drones-offline\descargas\python-packages future
pip install --no-index --find-links=C:\drones-offline\descargas\python-packages lxml
```

**Qu谷 hace:** Instala paquetes Python necesarios usando solo archivos locales (sin conexi車n a PyPI).

**Verificaci車n:**
```powershell
pip list | Select-String "pymavlink|MAVProxy|dronekit"
# Debe mostrar:
# dronekit          2.9.2
# MAVProxy          1.8.x
# pymavlink         2.4.x
```

**Si falla esto, intenta esto otro:**
- Instalar manualmente cada .whl: `pip install C:\drones-offline\descargas\python-packages\nombre_paquete.whl`
- Verificar compatibilidad: los archivos deben ser `cp311` (Python 3.11) y `win_amd64`

---

### Fase 3: Compilaci車n ArduPilot SITL

**Paso 3.1: Configurar entorno de compilaci車n**

```Cygwin
# Navegar al directorio ArduPilot
cd /cygdrive/d/PrjSC#/DronNQN/drone-control-system/level-0-learning/02-sitl/ardupilot
# Configurar waf (sistema de compilaci車n de ArduPilot)
python waf configure --board sitl
```

**Qu谷 hace:** Configura el sistema de compilaci車n waf para compilar el simulador SITL (Software In The Loop).

**Verificaci車n esperada:**
```
Setting top to                           : C:\Users\...\ardupilot 
Setting out to                           : C:\Users\...\ardupilot\build 
Checking for 'msvc' (C compiler)         : not found 
Checking for 'gcc' (C compiler)          : C:\cygwin64\bin\gcc 
Checking for 'g++' (C++ compiler)      : C:\cygwin64\bin\g++ 
Checking for program 'python'            : C:\...\python.exe 
Checking for program 'git'               : C:\cygwin64\bin\git 
Checking for program 'cmake'             : not found 
'configure' finished successfully (2.345s)
```

**Si falla esto, intenta esto otro:**
- Si no encuentra gcc: Verificar que Cygwin est芍 en el PATH
- Si falla cmake: Descargar cmake portable desde https://cmake.org/download/ (versi車n Windows x64 .zip)

---

**Paso 3.2: Compilar ArduCopter SITL**

```Cygwin
# Compilar el simulador de helic車ptero/dron cuadric車ptero
python waf build --target bin/arducopter
```

**Qu谷 hace:** Compila el firmware ArduCopter en modo SITL (simulador). Esto toma **15-30 minutos** en la primera ejecuci車n.

**Verificaci車n esperada:**
```
Waf: Entering directory `C:\Users\...\ardupilot\build\sitl'
[1/4] Compiling libraries\AP_Common\AP_Common.cpp
...
[1234/1234] Linking build/sitl/bin/arducopter
Waf: Leaving directory `C:\Users\...\ardupilot\build\sitl'
'build' finished successfully (18m32.456s)
```

**Si falla esto, intenta esto otro:**
- **Error "gcc not found":** Reinstalar Cygwin con paquetes gcc-core y gcc-g++
- **Error de memoria:** Cerrar aplicaciones pesadas, compilar con `python waf build -j1` (un solo hilo)
- **Error de espacio:** Liberar espacio en disco (necesita ~5GB libres)
- **Error de permisos:** Ejecutar PowerShell como Administrador

---

**Paso 3.3: Compilar ArduPlane SITL (opcional pero recomendado)**

```Cygwin
# Compilar simulador de ala fija (avi車n)
python waf build --target bin/arduplane
```

**Qu谷 hace:** Compila el firmware ArduPlane en modo SITL (opcional, 迆til para simular diferentes tipos de drones).

**Verificaci車n:**
```
'build' finished successfully (12m45.123s)
# Archivo generado: build/sitl/bin/arduplane
```

---

### Fase 4: Prueba Inicial del Simulador

**Paso 4.1: Ejecutar SITL por primera vez**

```powershell
# Navegar al directorio de binarios compilados
cd D:\PrjSC#\DronNQN\drone-control-system\level-0-learning\02-sitl\ardupilot\build\sitl\bin

# Ejecutar simulador ArduCopter
.\arducopter.exe --model quad --home -38.9517,-68.0592,270,0
```

**Qu谷 hace:** Lanza el simulador ArduCopter con:
- Modelo: cuadric車ptero (`quad`)
- Ubicaci車n: Neuqu谷n Capital (lat -38.9517, lon -68.0592, alt 270m, heading 0～)

**Verificaci車n esperada:**
```
Connect tcp:127.0.0.1:5760 wait
Starting sketch 'ArduCopter'
Starting SITL input
Using Irlock at port : 9005
bind port 5760 for 0
Serial port 0 on TCP port 5760
Waiting for connection ....
```

**Si falla esto, intenta esto otro:**
- **Error "no se reconoce como comando interno":** Verificar que el archivo `arducopter.exe` existe en `build/sitl/bin/`
- **Error de puerto en uso:** Cambiar puerto: `--uartA tcp:0:listen:5761`
- **Pantalla negra/blank:** Instalar X11 server (VcXsrv) para Windows desde https://sourceforge.net/projects/vcxsrv/

---

**Paso 4.2: Verificar puertos de comunicaci車n**

```powershell
# En otra ventana de PowerShell (no cerrar la del simulador)
netstat -an | Select-String "5760|5761|5762"
```

**Qu谷 hace:** Verifica que el simulador est芍 escuchando en los puertos MAVLink est芍ndar.

**Verificaci車n esperada:**
```
  TCP    127.0.0.1:5760         0.0.0.0:0              LISTENING
  TCP    127.0.0.1:5761         0.0.0.0:0              LISTENING
  TCP    127.0.0.1:5762         0.0.0.0:0              LISTENING
```

---

### Fase 5: Instalaci車n MAVProxy (Ground Control Station CLI)

**Paso 5.1: Verificar instalaci車n MAVProxy**

```powershell
# Verificar que MAVProxy se instal車 correctamente
mavproxy.py --version
```

**Qu谷 hace:** Verifica que MAVProxy (interfaz de l赤nea de comandos para MAVLink) est芍 instalado.

**Verificaci車n esperada:**
```
MAVProxy 1.8.x
```

**Si falla esto, intenta esto otro:**
- Si no se reconoce: `python -m pip install --no-index --find-links=C:\drones-offline\descargas\python-packages MAVProxy`
- Si falta wxPython: Instalar manualmente desde archivos descargados

---

**Paso 5.2: Conectar MAVProxy al simulador**

```powershell
# Conectar MAVProxy al SITL en puerto 5760
mavproxy.py --master=tcp:127.0.0.1:5760 --out=udp:127.0.0.1:14550 --out=udp:127.0.0.1:14551
```

**Qu谷 hace:** Conecta MAVProxy al simulador SITL y retransmite telemetr赤a en puertos UDP 14550/14551 (para Mission Planner u otros GCS).

**Verificaci車n esperada:**
```
Connect tcp:127.0.0.1:5760 source_system=255
Log Directory: 
Telemetry log: mav.tlog
MAV> Waiting for heartbeat from tcp:127.0.0.1:5760
online system 1 STABILIZE> Mode STABILIZE
AP: ArduCopter V4.5.x (...)
AP: Frame: QUAD
Received 915 parameters
Saved 915 parameters to mav.parm
```

**Si falla esto, intenta esto otro:**
- **"Connection refused":** Verificar que SITL est芍 corriendo en el puerto correcto
- **"ModuleNotFoundError":** Reinstalar pymavlink: `pip install --no-index --find-links=C:\drones-offline\descargas\python-packages pymavlink`
- **Sin heartbeat:** Esperar 10-30 segundos, el simulador tarda en inicializar

---

### Fase 6: Checkpoint de Verificaci車n

**Paso 6.1: Verificar estado del sistema**

```powershell
# En la consola MAVProxy (donde aparece MAV>), escribir:
status
```

**Qu谷 hace:** Muestra estado del dron simulado.

**Verificaci車n esperada:**
```
STABILIZE> status
ARMED: False
Mode: STABILIZE
Position: -38.9517000 -68.0592000 alt: 270.00m
Speed: 0.00 m/s
Heading: 0 deg
```

**Paso 6.2: Verificar mensajes MAVLink**

```powershell
# En MAVProxy, ver mensajes GPS
gps status
```

**Qu谷 hace:** Muestra estado del GPS simulado.

**Verificaci車n esperada:**
```
STABILIZE> gps status
GPS 1: detected=1, status=3, nsats=10, hdop=1.2, lat=-38.9517000, lon=-68.0592000, alt=270.00m
```

**Paso 6.3: Guardar evidencia de funcionamiento**

```powershell
# Crear archivo de log de verificaci車n
"D:\PrjSC#\DronNQN\drone-control-system\level-0-learning\02-sitl\VERIFICACION-0.1.2.md"
```

Contenido del archivo:
```markdown
# Verificaci車n Tarea 0.1.2 - ArduPilot SITL

Fecha: [FECHA_ACTUAL]
Estado: ? COMPLETADO

## Checklist de Verificaci車n
- [x] Git instalado: version [VERSI車N]
- [x] Python 3.11 instalado: [VERSI車N]
- [x] Cygwin instalado con gcc/g++
- [x] ArduPilot clonado en: [RUTA]
- [x] pymavlink instalado: [VERSI車N]
- [x] MAVProxy instalado: [VERSI車N]
- [x] ArduCopter compilado exitosamente
- [x] SITL ejecut芍ndose en puerto 5760
- [x] MAVProxy conectado y recibiendo heartbeat
- [x] GPS reportando posici車n Neuqu谷n

## Comandos de inicio r芍pido (para uso futuro)
1. Terminal 1 - Simulador:
   cd D:\PrjSC#\DronNQN\drone-control-system\level-0-learning\02-sitl\ardupilot\build\sitl\bin
   .\arducopter.exe --model quad --home -38.9517,-68.0592,270,0

2. Terminal 2 - MAVProxy:
   mavproxy.py --master=tcp:127.0.0.1:5760 --out=udp:127.0.0.1:14550

3. Terminal 3 - Tu script Python (futuro):
   python mavlink_echo.py
```

---

## ?? SECCI車N: SI FALLA ESTO, INTENTA ESTO OTRO

### Problema: "gcc no se reconoce como comando interno"

**Diagn車stico:** Cygwin no est芍 en el PATH o no se instal車 gcc.

**Soluciones:**
1. Verificar PATH: `$env:Path -split ";" | Select-String "cygwin"`
2. Si no aparece, agregar manualmente: `[Environment]::SetEnvironmentVariable("Path", "C:\cygwin64\bin;" + $env:Path, "User")`
3. Reinstalar Cygwin seleccionando expl赤citamente paquetes `gcc-core` y `gcc-g++`

---

### Problema: "python waf configure" falla con "no compiler found"

**Diagn車stico:** waf no encuentra el compilador de Cygwin.

**Soluciones:**
1. Ejecutar desde Cygwin Terminal en lugar de PowerShell:
   ```bash
   # Abrir C:\cygwin64\Cygwin.bat
   cd /cygdrive/c/Users/TU_USUARIO/drone-control-system/level-0-learning/02-sitl/ardupilot
   python3 waf configure --board sitl
   ```
2. O especificar ruta completa: `python waf configure --board sitl --toolchain C:\cygwin64\bin`

---

### Problema: Compilaci車n falla con "error: no such file or directory"

**Diagn車stico:** Subm車dulos de git no se descargaron completamente.

**Soluciones:**
1. Si hay internet disponible temporalmente:
   ```powershell
   cd D:\PrjSC#\DronNQN\drone-control-system\level-0-learning\02-sitl\ardupilot
   git submodule update --init --recursive
   ```
2. Si completamente offline, descargar manualmente:
   - https://github.com/ArduPilot/mavlink ↙ extraer en `modules/mavlink/`
   - https://github.com/ArduPilot/uavcan ↙ extraer en `modules/uavcan/`

---

### Problema: MAVProxy no muestra datos del dron

**Diagn車stico:** Conexi車n MAVLink no establecida.

**Soluciones:**
1. Verificar orden de inicio: Primero SITL, luego MAVProxy
2. Verificar puertos: `netstat -an | Select-String "5760"`
3. Intentar conexi車n alternativa: `mavproxy.py --master=tcp:127.0.0.1:5760 --baudrate 115200`
4. Verificar firewall de Windows: Agregar excepci車n para Python

---

### Problema: "ModuleNotFoundError: No module named 'wx'"

**Diagn車stico:** Falta wxPython (interfaz gr芍fica de MAVProxy).

**Soluciones:**
1. Instalar desde archivos offline:
   ```powershell
   pip install --no-index --find-links=C:\drones-offline\descargas\python-packages wxPython
   ```
2. O usar MAVProxy sin GUI: `mavproxy.py --master=tcp:127.0.0.1:5760 --console` (la consola funciona sin wx)

---

## ?? ARCHIVOS GENERADOS (Para backup offline)

Despu谷s de completar esta tarea, estos archivos permiten reinstalar sin internet:

```
C:\drones-offline\
念岸岸 descargas\
岫   念岸岸 git\Git-2.43.0-64-bit.exe
岫   念岸岸 python\python-3.11.7-amd64.exe
岫   念岸岸 cygwin\setup-x86_64.exe + packages\
岫   念岸岸 python-packages\*.whl
岫   弩岸岸 MissionPlanner-latest.zip
念岸岸 ardupilot-source\ardupilot\    (c車digo fuente completo)
弩岸岸 [Backup del directorio build\sitl\bin una vez compilado]
```

---

## ? CHECKPOINT FINAL TAREA 0.1.2

| 赤tem | Verificaci車n | Estado |
|------|------------|--------|
| 1 | Git funciona | [ ] |
| 2 | Python 3.11 funciona | [ ] |
| 3 | Cygwin + gcc instalados | [ ] |
| 4 | pymavlink instalado | [ ] |
| 5 | MAVProxy instalado | [ ] |
| 6 | ArduCopter compilado (arducopter.exe existe) | [ ] |
| 7 | SITL ejecuta sin errores | [ ] |
| 8 | MAVProxy conecta y muestra "STABILIZE>" | [ ] |
| 9 | GPS reporta coordenadas | [ ] |
| 10 | Archivo VERIFICACION-0.1.2.md creado | [ ] |

**Si todos los checks est芍n marcados:** Puedes avanzar a **Tarea 0.1.3** (Levantar simulador y ver mensajes MAVLink).

**Si falta alg迆n check:** No avanzar. Resolver antes de continuar.

---

**Nota para el usuario:** Guarda este archivo `PROCEDIMIENTO-TAREA-0.1.2.md` en tu repositorio local en `D:\PrjSC#\DronNQN\drone-control-system\docs\procedimientos\` para referencia futura offline.

---

**Fin del documento**
