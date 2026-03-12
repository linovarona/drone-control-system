#!/usr/bin/env python3
"""
mavlink_echo.py - Tarea 0.1.5
Drone Control System Neuquén - Nivel 0 "Hello Drone"

Conecta al simulador SITL via MAVLink y muestra coordenadas GPS en tiempo real.
"""

import time
from pymavlink import mavutil

def main():
    # Configuración de conexión
    # Opción A: Conectar directamente al SITL (TCP 5760)
    # connection_string = 'tcp:127.0.0.1:5760'
    
    # Opción B: Conectar via MAVProxy (UDP 14550) - RECOMENDADO
    connection_string = 'udp:127.0.0.1:14550'
    
    print(f"Conectando a: {connection_string}")
    print("Esperando heartbeat del dron...")
    
    # Crear conexión MAVLink
    master = mavutil.mavlink_connection(connection_string)
    
    # Esperar primer heartbeat (confirma conexión)
    master.wait_heartbeat()
    print(f"✓ Heartbeat recibido de sistema {master.target_system}, componente {master.target_component}")
    print("Escuchando telemetría (Ctrl+C para salir)...")
    print("-" * 60)
    
    try:
        while True:
            # Recibir mensaje (bloqueante con timeout)
            msg = master.recv_match(blocking=True, timeout=1.0)
            
            if msg is None:
                print(".", end="", flush=True)
                continue
            
            # Filtrar solo GLOBAL_POSITION_INT (posición GPS)
            if msg.get_type() == 'GLOBAL_POSITION_INT':
                # Extraer datos (formato MAVLink: lat/lon en grados * 1e7, alt en mm)
                lat = msg.lat / 1e7
                lon = msg.lon / 1e7
                alt_relative = msg.relative_alt / 1000  # mm → metros
                alt_absolute = msg.alt / 1000             # mm → metros
                
                # Imprimir formato legible
                print(f"\rLat: {lat:10.7f}°, Lon: {lon:10.7f}°, Alt(rel): {alt_relative:6.1f}m, Alt(abs): {alt_absolute:6.1f}m", end="", flush=True)
                
                # También imprimir cada 5 segundos con timestamp (no bloqueante)
                if int(time.time()) % 5 == 0:
                    timestamp = time.strftime("%H:%M:%S")
                    print(f"\n[{timestamp}] Posición actualizada")
                    
    except KeyboardInterrupt:
        print("\n" + "-" * 60)
        print("Conexión cerrada por usuario (Ctrl+C)")
    except Exception as e:
        print(f"\n✗ Error: {e}")
    finally:
        master.close()
        print("Conexión MAVLink cerrada")

if __name__ == "__main__":
    main()