# Errores Comunes y Soluciones

## Python / Entorno

### Error: "python no se reconoce como comando"
**Solución:**
- Verificar que Python esté en PATH del sistema
- O usar `py` en lugar de `python`

### Error: "No module named 'x'"
**Solución:**
- Activar entorno virtual: `.\venv\Scripts\Activate.ps1`
- O instalar: `pip install x`

## Git

### Error: "git no se reconoce"
**Solución:**
- Reinstalar Git, reiniciar terminal
- O usar Git Bash en lugar de PowerShell

**Paso 3.1: Configurar entorno de compilación**
-PS D:\PrjSC#\DronNQN\drone-control-system\level-0-learning\02-sitl\ardupilot> 
--cd C:\Users\yo\drone-control-system\level-0-learning\02-sitl\ardupilot
	Err: cd : No se encuentra la ruta de acceso 'C:\Users\yo\drone-control-system\level-0-learning\02-sitl\ardupilot' porque no existe.
	
-mi ruta real :
--D:\PrjSC#\DronNQN\drone-control-system\level-0-learning\02-sitl\ardupilot

-PS D:\PrjSC#\DronNQN\drone-control-system\level-0-learning\02-sitl\ardupilot> py waf configure --board sitl
	Err:
		/usr/bin/python3: can't open file '/cygdrive/d/PrjSC#/DronNQN/drone-control-system/level-0-learning/02-sitl/ardupilot/modules/waf/waf-light': [Errno 2] No such file or directory
		Missing waf submodule. Trying to get it
		error: pathspec 'modules/waf' did not match any file(s) known to git
		Could not update submodule

## MAVLink / Simulador

### Error: [reservado para cuando ocurra]
**Solución:** [documentar cuando lo resuelva]