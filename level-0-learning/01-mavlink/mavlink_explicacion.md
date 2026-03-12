**Archivo:** `D:\PrjSC#\DronNQN\drone-control-system\level-0-learning\01-mavlink\mavlink_explicacion.md`

Secciones:
1. ¿Qué es MAVLink? (definición general)
2. Arquitectura de mensajes
3. `pymavlink` y `mavutil` en profundidad
4. Control de múltiples sistemas (255 elementos)
5. Ejemplo práctico con tu `mavlink_echo.py`

---

## 📝 Contenido sugerido (copiar y adaptar)

# MAVLink - Micro Air Vehicle Link

## 1. ¿Qué es MAVLink?

MAVLink es un protocolo de comunicación de mensajes binarios diseñado para sistemas robóticos aéreos no tripulados (drones). Es estándar de facto en la industria civil y militar.

### Características clave

| Aspecto | Descripción |
|---------|-------------|
| **Formato** 			| Mensajes binarios compactos (eficiente para radio/serial) |
| **Transporte** 		| TCP, UDP, Serial (UART), WebSocket |
| **Versión** 			| v1.0 (legacy) y v2.0 (actual, con signing/extensión) |
| **Descubrimiento** 	| Heartbeat automático (identifica sistemas en red) |
| **Límite teórico** 	| 255 sistemas (system_id), 255 componentes por sistema |

### Mensaje típico: GLOBAL_POSITION_INT

+--------+--------+--------+--------+--------+--------+--------+--------+
| STX    | LEN    | SEQ    | SYS    | COMP   | MSG_ID | PAYLOAD...      |
| 0xFD   | 0x21   | 0x01   | 0x01   | 0x01   | 0x21   | (33 bytes)      |
+--------+--------+--------+--------+--------+--------+--------+--------+
  1 byte   1 byte   1 byte   1 byte   1 byte   3 bytes   n bytes

Payload decodificado:
- lat: int32_t (grados * 1e7)
- lon: int32_t (grados * 1e7)  
- alt: int32_t (milímetros)
- relative_alt: int32_t (mm sobre home)
- vx, vy, vz: int16_t (cm/s)
- hdg: uint16_t (cénti-degrees)


## 2. Arquitectura de direccionamiento

MAVLink usa direccionamiento jerárquico de 2 niveles:

```
┌─────────────────────────────────────┐
│           MAVLink Network           │
│  (ej: UDP multicast 239.255.0.0)    │
└─────────────┬───────────────────────┘
              │
    ┌─────────┼─────────┐
    │         │         │
┌───▼───┐ ┌──▼────┐ ┌──▼────┐
│SYS 1  │ │SYS 2  │ │SYS 255│  ← system_id (1-255)
│GCS    │ │Drone A│ │Drone B│
└───┬───┘ └──┬────┘ └──┬────┘
    │        │         │
┌───▼───┐ ┌──▼────┐ ┌──▼────┐
│COMP 1 │ │COMP 1 │ │COMP 1 │  ← component_id (1-255)
│Radio  │ │Autopil│ │Autopil│
└───────┘ └──┬────┘ └───────┘
             │
        ┌────┴────┐
        │COMP 190 │  ← cámara gimbal
        │Gimbal   │
        └─────────┘
```

**Campos de dirección en cada mensaje:**
- `system_id` (uint8): Identifica el vehículo/sistema (1-255)
- `component_id` (uint8): Identifica subsistema dentro del vehículo (1-255)

## 3. mavutil - Utilidades MAVLink en Python

`mavutil` es el módulo principal de `pymavlink`. Proporciona abstracción de alto nivel sobre el protocolo binario.

### 3.1 Conexiones abstractas

```python
from pymavlink import mavutil

# TCP directo a autopiloto
master = mavutil.mavlink_connection('tcp:192.168.1.10:5760')

# UDP local (para recibir de MAVProxy)
master = mavutil.mavlink_connection('udp:127.0.0.1:14550')

# Serial directo (radio telemetry)
master = mavutil.mavlink_connection('/dev/ttyUSB0', baud=57600)  # Linux
master = mavutil.mavlink_connection('COM3', baud=57600)          # Windows

# UDP broadcast (escuchar todos los drones en red)
master = mavutil.mavlink_connection('udp:0.0.0.0:14550')
```

### 3.2 Descubrimiento automático

```python
# Esperar heartbeat de cualquier sistema
master.wait_heartbeat()
print(f"Detectado sistema {master.target_system}, componente {master.target_component}")

# Ahora master solo "habla" con ese sistema/componente
# Los mensajes se envían automáticamente a target_system/target_component
```

### 3.3 Recepción de mensajes

```python
# Bloqueante (espera hasta recibir)
msg = master.recv_match(blocking=True)

# Bloqueante con timeout (no se cuelga)
msg = master.recv_match(blocking=True, timeout=1.0)

# Filtrar por tipo de mensaje
msg = master.recv_match(type='GLOBAL_POSITION_INT', blocking=True)

# No bloqueante (poll)
msg = master.recv_match(blocking=False)
if msg:
    print(msg)
```

### 3.4 Envío de comandos

```python
# Cambiar modo de vuelo (ej: a GUIDED = 4)
master.set_mode(4)

# Armar motores
master.arducopter_arm()

# Despegar (altitud en metros)
master.mav.command_long_send(
    master.target_system,      # system_id destino
    master.target_component,   # component_id destino
    mavutil.mavlink.MAV_CMD_NAV_TAKEOFF,
    0,                         # confirmation
    0, 0, 0, 0,                # parámetros 1-4 (no usados)
    0,                         # lat (0 = actual)
    0,                         # lon (0 = actual)
    10                         # altitud (metros)
)
```

## 4. Control de múltiples sistemas (hasta 255)

### 4.1 Arquitectura para flota de drones

Para controlar N drones simultáneamente (ej: 3 drones para Nivel 1 MVP):

```
┌────────────────────────────────────────┐
│         Tu Script Python (GCS)         │
│  ┌─────────┐ ┌─────────┐ ┌─────────┐   │
│  │Conexión1│ │Conexión2│ │Conexión3│   │
│  │Drone A  │ │Drone B  │ │Drone C  │   │
│  │sys=1    │ │sys=2    │ │sys=3    │   │
│  └────┬────┘ └────┬────┘ └────┬────┘   │
└───────┼───────────┼───────────┼────────┘
        │           │           │
    UDP:14550   UDP:14551   UDP:14552
        │           │           │
┌───────▼───────────▼───────────▼────────┐
│           MAVProxy (puente)            │
│  ┌─────────┐ ┌─────────┐ ┌─────────┐   │
│  │TCP:5760 │ │TCP:5762 │ │TCP:5764 │   │ ← Puertos SITL
│  │SITL #1  │ │SITL #2  │ │SITL #3  │   │
│  │sys=1    │ │sys=2    │ │sys=3    │   │
│  └─────────┘ └─────────┘ └─────────┘  │
└────────────────────────────────────────┘
```

### 4.2 Implementación en Python

```python
#!/usr/bin/env python3
"""
multi_drone_monitor.py - Control de flota MAVLink
Ejemplo para 3 drones simultáneos (Nivel 1 MVP)
"""

import time
from pymavlink import mavutil

class DroneConnection:
    """Abstracción de conexión a un dron específico"""
    
    def __init__(self, connection_string, system_id, name):
        self.name = name
        self.system_id = system_id
        self.master = mavutil.mavlink_connection(connection_string)
        self.connected = False
        self.position = {'lat': 0, 'lon': 0, 'alt': 0}
        
    def wait_connection(self, timeout=10):
        """Esperar heartbeat del dron específico"""
        print(f"[{self.name}] Esperando sistema {self.system_id}...")
        
        start = time.time()
        while time.time() - start < timeout:
            msg = self.master.recv_match(type='HEARTBEAT', blocking=False)
            if msg and msg.get_srcSystem() == self.system_id:
                self.connected = True
                print(f"[{self.name}] ✓ Conectado (sys:{msg.get_srcSystem()}, comp:{msg.get_srcComponent()})")
                return True
            time.sleep(0.1)
        
        print(f"[{self.name}] ✗ Timeout")
        return False
    
    def update_position(self):
        """Actualizar posición desde último mensaje"""
        # Recibir todos los mensajes pendientes
        while True:
            msg = self.master.recv_match(type='GLOBAL_POSITION_INT', blocking=False)
            if msg is None:
                break
            if msg.get_srcSystem() == self.system_id:
                self.position = {
                    'lat': msg.lat / 1e7,
                    'lon': msg.lon / 1e7,
                    'alt': msg.relative_alt / 1000
                }
        return self.position
    
    def get_distance_to(self, other_drone):
        """Calcular distancia 3D a otro dron (fórmula Haversine)"""
        from math import radians, sin, cos, sqrt, atan2
        
        lat1, lon1, alt1 = self.position['lat'], self.position['lon'], self.position['alt']
        lat2, lon2, alt2 = other_drone.position['lat'], other_drone.position['lon'], other_drone.position['alt']
        
        # Haversine para distancia horizontal
        R = 6371000  # Radio Tierra en metros
        phi1, phi2 = radians(lat1), radians(lat2)
        dphi = radians(lat2 - lat1)
        dlambda = radians(lon2 - lon1)
        
        a = sin(dphi/2)**2 + cos(phi1)*cos(phi2)*sin(dlambda/2)**2
        c = 2 * atan2(sqrt(a), sqrt(1-a))
        distance_horizontal = R * c
        
        # Distancia vertical
        distance_vertical = abs(alt2 - alt1)
        
        # Distancia 3D (Euclidiana)
        distance_3d = sqrt(distance_horizontal**2 + distance_vertical**2)
        
        return distance_3d

def main():
    """Monitor de flota 3 drones"""
    
    # Configurar 3 conexiones (diferentes puertos UDP)
    drones = [
        DroneConnection('udp:127.0.0.1:14550', system_id=1, name="Drone-A"),
        DroneConnection('udp:127.0.0.1:14551', system_id=2, name="Drone-B"),
        DroneConnection('udp:127.0.0.1:14552', system_id=3, name="Drone-C"),
    ]
    
    # Conectar a todos
    for drone in drones:
        drone.wait_connection(timeout=5)
    
    print("\n" + "="*70)
    print("MONITOREO DE FLOTA - Presione Ctrl+C para salir")
    print("="*70)
    
    try:
        while True:
            # Actualizar posiciones
            for drone in drones:
                drone.update_position()
            
            # Mostrar tabla de posiciones
            print(f"\n{'Hora':<10} {'Dron':<10} {'Lat':<12} {'Lon':<12} {'Alt':<8}")
            print("-" * 60)
            timestamp = time.strftime("%H:%M:%S")
            
            for drone in drones:
                if drone.connected:
                    p = drone.position
                    print(f"{timestamp:<10} {drone.name:<10} {p['lat']:12.7f} {p['lon']:12.7f} {p['alt']:6.1f}m")
                else:
                    print(f"{timestamp:<10} {drone.name:<10} {'--- DESCONECTADO ---':<40}")
            
            # Verificar distancias (alerta de colisión)
            print("\nDistancias entre drones:")
            for i, d1 in enumerate(drones):
                for j, d2 in enumerate(drones):
                    if i < j and d1.connected and d2.connected:
                        dist = d1.get_distance_to(d2)
                        status = "⚠️ ALERTA" if dist < 50 else "✓ OK"
                        print(f"  {d1.name} ↔ {d2.name}: {dist:.1f}m {status}")
            
            time.sleep(1)
            
    except KeyboardInterrupt:
        print("\n\nCerrando conexiones...")
        for drone in drones:
            drone.master.close()
        print("Monitor finalizado.")

if __name__ == "__main__":
    main()
```

### 4.3 Límites del protocolo

| Límite | Valor | Notas prácticas |
|--------|-------|-----------------|
| `system_id` 		| 1-255 | 0 reservado para broadcast |
| `component_id` 	| 1-255 | 1=autopiloto, 190=gimbal, etc. |
| Mensajes/segundo 	| ~1000 | Limitado por baudrate físico |
| Latencia típica 	| 10-100ms | Depende de transporte (UDP < TCP < Serial) |

**En la práctica:**
- 255 drones = límite teórico absoluto
- 10-50 drones = operable con buena red (WiFi mesh)
- 3-5 drones = caso típico MVP U-space (Nivel 1)

## 5. Tu implementación: mavlink_echo.py

Análisis de tu código actual:

```python
# Punto clave: mavutil abstrae el protocolo binario
master = mavutil.mavlink_connection('udp:127.0.0.1:14550')

# Descubrimiento automático del sistema
master.wait_heartbeat()  # Bloqueante hasta recibir primer HEARTBEAT

# Filtro implícito: master ahora solo procesa mensajes de ese system_id
msg = master.recv_match(type='GLOBAL_POSITION_INT', blocking=True)

# Decodificación automática de campos binarios a tipos Python
lat = msg.lat / 1e7  # int32_t (grados * 10^7) → float decimal
```

### Mejora sugerida para tu script:

```python
# Agregar manejo de múltiples system_id (futuro-proof)
def listen_for_all_systems(connection_string):
    """Escuchar cualquier dron que aparezca en la red"""
    master = mavutil.mavlink_connection(connection_string)
    
    known_systems = set()
    
    while True:
        msg = master.recv_match(blocking=True)
        if msg:
            src_system = msg.get_srcSystem()
            
            if src_system not in known_systems:
                known_systems.add(src_system)
                print(f"Nuevo sistema detectado: {src_system}")
            
            if msg.get_type() == 'GLOBAL_POSITION_INT':
                print(f"[Sys:{src_system}] Lat:{msg.lat/1e7}, Lon:{msg.lon/1e7}")
```

## Referencias

- Especificación MAVLink: https://mavlink.io/en/
- Message definitions: https://github.com/ArduPilot/mavlink/tree/master/message_definitions
- pymavlink docs: https://github.com/ArduPilot/pymavlink
- ArduPilot MAVLink interface: https://ardupilot.org/dev/docs/mavlink-basics.html
```

---

## ✅ Checkpoint Tarea 0.1.4

| Ítem | Verificación | Estado |
|------|------------|--------|
| 1 | Archivo `mavlink_explicacion.md` creado | [x] |
| 2 | Sección "¿Qué es MAVLink?" con definición propia | [x] |
| 3 | Explicación `mavutil` con ejemplos de código | [x] |
| 4 | Sección control 255 elementos (arquitectura + código) | [x] |
| 5 | Referencias a documentación oficial | [x] |
| 6 | Guardado en `level-0-learning/01-mavlink/` | [x] |

