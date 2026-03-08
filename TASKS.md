# 📋 TASKS.md - Plan de Implementación Drone Control System Neuquén

> **Proyecto:** Sistema de Control Aéreo para Drones (U-space/USSP)  
> **Enfoque:** Aprender haciendo, cumplir paso a paso  
> **Filosofía:** MVP funcional → Normativa por capas → Validación con cliente  
> **Ubicación:** Neuquén, Argentina - Vaca Muerta  
> **Documento fuente:** NQN_CONTEXTO_1.pdf, Resolución 550/2025, RAAC Parte 102  
> **Fecha de creación:** 2026-03-06  
> **Versión:** 2.0.0 - Estructura Pedagógica Progresiva

---

## 🎯 ESTRUCTURA DE NIVELES DE APRENDIZAJE

| Nivel | Nombre | Duración | Objetivo | Tag Git | Estado Global |
|-------|--------|----------|----------|---------|---------------|
| **0** | Hello Drone | Semanas 1-2 | Entender cómo se comunica un dron, sin preocuparte por normas | `v0.0.x-learning` | [ ] |
| **1** | Mini U-Space (MVP) | Semanas 3-6 | Sistema que evite colisiones entre 2-3 drones simulados | `v0.1.x-mvp` | [ ] |
| **2** | Producto Piloto | Semanas 7-14 | Listo para que Uali o Ministerio prueben en campo (sin autorización ANAC todavía) | `v0.2.x-pilot` | [ ] |
| **3** | Producto Formal | Semanas 15-26 | Cumplimiento ANAC, autorización operacional | `v1.0.x` | [ ] |

---

## 📌 CONVENCIONES

### Estados de Tarea
- `[ ]` - Pendiente
- `[~]` - En progreso  
- `[x]` - Completada
- `[!]` - Bloqueada (requiere ayuda/externo)
- `[?]` - En evaluación (¿realmente necesaria?)

### Prioridades
- **P0:** Bloqueante para pasar de nivel
- **P1:** Importante para funcionalidad del nivel
- **P2:** Mejora, puede esperar al siguiente nivel
- **P3:** Nice to have, documentar para futuro

### Iconos de Dificultad
- 🟢 **Fácil** - Conocés la tecnología
- 🟡 **Medio** - Nuevo concepto, documentación clara
- 🔴 **Difícil** - Requiere investigación o ayuda externa
- ⚫ **Muy difícil** - Bloqueante, considerar simplificar

---

# NIVEL 0: "HELLO DRONE" (Semanas 1-2)
## Objetivo: Entender cómo se comunica un dron, sin preocuparte por normas

> **Mentalidad:** "Soy un estudiante. Mi meta es entender el dominio, no construir producto."  
> **Éxito:** Veo coordenadas de un dron simulado moviéndose en tiempo real.

---

## Fase 0.1: Laboratorio Personal

| ID | Tarea | Prioridad | Dificultad | Estado | Asignado | Notas |
|----|-------|-----------|------------|--------|----------|-------|
| 0.1.1 | Crear estructura de carpetas `level-0-learning/` | P0 | 🟢 | [ ] | | 4 carpetas: 01-mavlink, 02-sitl, 03-api, 04-telemetria |
| 0.1.2 | Instalar ArduPilot SITL (simulador gratuito) | P0 | 🟡 | [ ] | | [Guía oficial](https://ardupilot.org/dev/docs/sitl-simulator-software-in-the-loop.html) |
| 0.1.3 | Levantar simulador y ver mensajes MAVLink en consola | P0 | 🟡 | [ ] | | Objetivo: ver `GLOBAL_POSITION_INT` |
| 0.1.4 | Documentar: "¿Qué es MAVLink?" en glosario | P0 | 🟢 | [ ] | | Tu propia explicación, no copiar |
| 0.1.5 | Crear primer script Python: `mavlink_echo.py` | P0 | 🟡 | [ ] | | Conecta al simulador, imprime lat/lon/alt |
| 0.1.6 | **CHECKPOINT:** ¿Veo coordenadas cambiando en tiempo real? | P0 | 🟢 | [ ] | | Si NO, no avanzar hasta resolver |

---

## Fase 0.2: Primer API

| ID | Tarea | Prioridad | Dificultad | Estado | Asignado | Notas |
|----|-------|-----------|------------|--------|----------|-------|
| 0.2.1 | Crear API FastAPI "hola mundo" | P0 | 🟢 | [ ] | | `GET /` → `{"message": "Drone Control System"}` |
| 0.2.2 | Endpoint `POST /telemetry` que reciba JSON | P0 | 🟢 | [ ] | | Guardar en variable (no BD todavía) |
| 0.2.3 | Script `drone_bot.py` que envíe telemetría falsa a la API | P0 | 🟢 | [ ] | | Simular dron moviéndose en círculo |
| 0.2.4 | Verificar: ¿llegan los datos? ¿se ven en consola? | P0 | 🟢 | [ ] | | Usar Postman o `curl` |
| 0.2.5 | **CHECKPOINT:** API + simulador funcionando juntos | P0 | 🟢 | [ ] | | Video de 30 segundos como evidencia |

---

## Fase 0.3: Glosario y Documentación

| ID | Tarea | Prioridad | Dificultad | Estado | Asignado | Notas |
|----|-------|-----------|------------|--------|----------|-------|
| 0.3.1 | Crear `docs/00-glosario/aeronautico.md` | P0 | 🟢 | [ ] | | 20 términos mínimo |
| 0.3.2 | Agregar términos: VLOS, BVLOS, AG, AGL, RPA, RPAS, GCS | P0 | 🟡 | [ ] | | Definir en tus propias palabras |
| 0.3.3 | Crear `docs/00-glosario/tecnico.md` | P1 | 🟢 | [ ] | | MAVLink, telemetría, GCS, waypoint |
| 0.3.4 | Crear `docs/01-diario-de-aprendizaje/semana-1.md` | P1 | 🟢 | [ ] | | "Hoy aprendí que..." |
| 0.3.5 | **CHECKPOINT:** ¿Puedo explicar 5 términos sin mirar apuntes? | P0 | 🟢 | [ ] | | Prueba con alguien externo |

---

## Fase 0.4: Cierre de Nivel 0

| ID | Tarea | Prioridad | Dificultad | Estado | Asignado | Notas |
|----|-------|-----------|------------|--------|----------|-------|
| 0.4.1 | Compilar todo: `python -m py_compile` sin errores | P0 | 🟢 | [ ] | | |
| 0.4.2 | Crear `README.md` nivel 0: cómo ejecutar | P0 | 🟢 | [ ] | | Instrucciones para "yo del futuro" |
| 0.4.3 | Tag Git: `git tag -a v0.0.1-learning -m "Nivel 0: Fundamentos"` | P0 | 🟢 | [ ] | | Punto de restauración |
| 0.4.4 | **DECISIÓN:** ¿Entiendo cómo habla un dron? ¿Sigo o repaso? | P0 | 🟡 | [ ] | | Si NO → quedarse en Nivel 0 |

---

### Checklist de Cierre Nivel 0

- [ ] **Compilación:** Scripts de Python ejecutan sin errores
- [ ] **Funcional:** Veo coordenadas de dron simulado en tiempo real
- [ ] **Documentación:** Glosario con 20+ términos, diario de aprendizaje
- [ ] **Punto de restauración:** Tag `v0.0.1-learning` creado
- [ ] **Validación personal:** Puedo explicar MAVLink a alguien en 2 minutos

---

# NIVEL 1: "MINI U-SPACE" (Semanas 3-6)
## Objetivo: Sistema que evite colisiones entre 2-3 drones simulados

> **Mentalidad:** "Construyo mi primer producto real. Funciona en mi computadora, no necesita autorización."  
> **Éxito:** 3 drones simulados, alertas de colisión < 1 segundo, demo grabada en video.

---

## Fase 1.1: Estructura MVP

| ID | Tarea | Prioridad | Dificultad | Estado | Asignado | Notas |
|----|-------|-----------|------------|--------|----------|-------|
| 1.1.1 | Crear `level-1-mvp/` con estructura clara | P0 | 🟢 | [ ] | | edge-gateway/, cloud-platform/, simulator/, shared/ |
| 1.1.2 | Copiar lecciones de nivel 0 (no empezar de cero) | P0 | 🟢 | [ ] | | Reutilizar `mavlink_echo.py` |
| 1.1.3 | Setup entorno virtual Python para MVP | P0 | 🟢 | [ ] | | `requirements.txt` con versiones fijas |
| 1.1.4 | **CHECKPOINT:** Estructura lista, puedo navegar sin perderme | P0 | 🟢 | [ ] | | |

---

## Fase 1.2: Edge Gateway (El Cerebro en Tiempo Real)

| ID | Tarea | Prioridad | Dificultad | Estado | Asignado | Notas |
|----|-------|-----------|------------|--------|----------|-------|
| 1.2.1 | FastAPI con WebSocket `/ws/telemetry` | P0 | 🟡 | [ ] | | Recibir telemetría en tiempo real |
| 1.2.2 | Almacenar estado de drones en memoria (dict) | P0 | 🟢 | [ ] | | `active_drones: Dict[str, dict]` |
| 1.2.3 | **PRIMER ALGORITMO:** Calcular distancia 3D entre 2 drones | P0 | 🟡 | [ ] | | Fórmula Haversine + altitud |
| 1.2.4 | Emitir ALERTA si distancia < 100 metros | P0 | 🟢 | [ ] | | Print en consola + log |
| 1.2.5 | Simular 2 drones cruzándose: ¿suena la alerta? | P0 | 🟢 | [ ] | | Escenario `2-drones-cruzandose.json` |
| 1.2.6 | **CHECKPOINT:** Alerta funciona, latencia < 1 segundo | P0 | 🟢 | [ ] | | Medir con `time.perf_counter()` |
| 1.2.7 | Agregar predicción simple: "¿se van a chocar en 30 seg?" | P1 | 🟡 | [ ] | | Proyectar posición con velocidad |
| 1.2.8 | Configurar `config.yaml`: `distancia_seguridad: 50m` | P1 | 🟢 | [ ] | | Parametrizable |

---

## Fase 1.3: Cloud Platform (La Memoria)

| ID | Tarea | Prioridad | Dificultad | Estado | Asignado | Notas |
|----|-------|-----------|------------|--------|----------|-------|
| 1.3.1 | Express.js básico con TypeScript | P0 | 🟡 | [ ] | | Si no conocés, usar JavaScript vanilla |
| 1.3.2 | API `POST /flight-plans` (guardar plan de vuelo) | P0 | 🟢 | [ ] | | SQLite, no PostgreSQL todavía |
| 1.3.3 | API `GET /drones` (listar drones activos) | P0 | 🟢 | [ ] | | Leer desde Edge vía HTTP |
| 1.3.4 | Geocercas simples: "acá no podés volar" | P0 | 🟡 | [ ] | | Polígono básico, punto adentro/afuera |
| 1.3.5 | **CHECKPOINT:** Puedo planificar vuelo y verlo en lista | P0 | 🟢 | [ ] | | |

---

## Fase 1.4: Simulador Mejorado

| ID | Tarea | Prioridad | Dificultad | Estado | Asignado | Notas |
|----|-------|-----------|------------|--------|----------|-------|
| 1.4.1 | `drone_bot.py` con 3 drones simultáneos | P0 | 🟢 | [ ] | | Threads o asyncio |
| 1.4.2 | Escenario: patrulla de ductos (3 drones en línea) | P1 | 🟢 | [ ] | | Simular operación Uali simplificada |
| 1.4.3 | Escenario: búsqueda grid (patrón Ministerio) | P1 | 🟢 | [ ] | | Simular operación Ministerio |
| 1.4.4 | **CHECKPOINT:** 3 drones moviéndose, alertas funcionando | P0 | 🟢 | [ ] | | Video de demostración |

---

## Fase 1.5: Dashboard Web (Ojos del Operador)

| ID | Tarea | Prioridad | Dificultad | Estado | Asignado | Notas |
|----|-------|-----------|------------|--------|----------|-------|
| 1.5.1 | HTML simple con Leaflet.js (mapa open source) | P0 | 🟡 | [ ] | | Más simple que Google Maps |
| 1.5.2 | Mostrar drones como puntos que se mueven | P0 | 🟡 | [ ] | | WebSocket del Edge |
| 1.5.3 | Cambiar color si hay alerta (verde → amarillo → rojo) | P0 | 🟢 | [ ] | | |
| 1.5.4 | Sonido de alerta cuando drones cercanos | P1 | 🟢 | [ ] | | Beep simple del navegador |
| 1.5.5 | **CHECKPOINT:** Miro el mapa y veo la colisión venir | P0 | 🟢 | [ ] | | Demo grabada en video |

---

## Fase 1.6: Normativa Básica (Solo lo Esencial)

| ID | Tarea | Prioridad | Dificultad | Estado | Asignado | Notas |
|----|-------|-----------|------------|--------|----------|-------|
| 1.6.1 | Leer 102.17 e identificar 8 puntos del MOE | P0 | 🔴 | [ ] | | Resumen en español simple |
| 1.6.2 | Documentar: "¿Qué puntos 102.17 cumple mi MVP?" | P0 | 🟡 | [ ] | | Honestidad: probablemente 2-3 |
| 1.6.3 | Crear `docs/02-normativa-basica/checklist-mvp.md` | P1 | 🟢 | [ ] | | "¿Qué NECESITO del 102 para arrancar?" |
| 1.6.4 | **DECISIÓN:** ¿Sigo a Nivel 2 o fortalezco normativa? | P0 | 🟡 | [ ] | | Recomendación: seguir, aprender con cliente |

---

## Fase 1.7: Cierre de Nivel 1 (MVP Funcional)

| ID | Tarea | Prioridad | Dificultad | Estado | Asignado | Notas |
|----|-------|-----------|------------|--------|----------|-------|
| 1.7.1 | Video de 3 minutos: "Así evitamos una colisión" | P0 | 🟢 | [ ] | | Para mostrar a Uali/Ministerio |
| 1.7.2 | Demo con alguien externo, recibir feedback | P0 | 🟢 | [ ] | | Amigo, familiar, mentor |
| 1.7.3 | Compilación: Docker build exitoso | P1 | 🟡 | [ ] | | `docker-compose up` levanta todo |
| 1.7.4 | Tests unitarios básicos (pytest, jest) | P1 | 🟡 | [ ] | | Cobertura > 50% en algoritmos críticos |
| 1.7.5 | Documentación: `README.md` con instrucciones claras | P0 | 🟢 | [ ] | | "Ejecutar en 3 comandos" |
| 1.7.6 | Tag Git: `v0.1.0-mvp` | P0 | 🟢 | [ ] | | Punto de restauración |
| 1.7.7 | **VALIDACIÓN:** ¿Uali/Ministerio dicen "interesante, quiero probar"? | P0 | 🔴 | [ ] | | Si NO → ajustar hasta que sí |

---

### Checklist de Cierre Nivel 1

- [ ] **Compilación:** Docker compose build exitoso
- [ ] **Funcional:** 3 drones simulados, alertas de colisión < 1 segundo
- [ ] **Demo:** Video de 3 minutos mostrando prevención de colisión
- [ ] **Feedback:** Alguien externo vio la demo y entendió el valor
- [ ] **Documentación:** README claro, glosario actualizado, resumen 102.17
- [ ] **Punto de restauración:** Tag `v0.1.0-mvp` creado
- [ ] **Validación comercial:** Cliente potencial (Uali/Ministerio) quiere probar

---

# NIVEL 2: "PRODUCTO PILOTO" (Semanas 7-14)
## Objetivo: Listo para que Uali o Ministerio prueben en campo (sin autorización ANAC todavía)

> **Mentalidad:** "Mi cliente me enseña el negocio. Construyo lo que necesitan, documento para ANAC después."  
> **Éxito:** Cliente opera 1-2 drones reales con mi sistema y dice "esto nos sirve".

---

## Fase 2.1: Arquitectura de Producto Piloto

| ID | Tarea | Prioridad | Dificultad | Estado | Asignado | Notas |
|----|-------|-----------|------------|--------|----------|-------|
| 2.1.1 | Crear `level-2-pilot/` (no borrar MVP, es backup) | P0 | 🟢 | [ ] | | Copiar lo que funciona |
| 2.1.2 | Separar claramente Edge vs Cloud vs Dashboard | P0 | 🟢 | [ ] | | Tres servicios independientes |
| 2.1.3 | Agregar Docker Compose con 3 servicios + BD | P0 | 🟡 | [ ] | | PostgreSQL ahora sí |
| 2.1.4 | **CHECKPOINT:** `docker-compose up` levanta todo el sistema | P0 | 🟢 | [ ] | | |

---

## Fase 2.2: Edge Gateway Mejorado (Conexión Real)

| ID | Tarea | Prioridad | Dificultad | Estado | Asignado | Notas |
|----|-------|-----------|------------|--------|----------|-------|
| 2.2.1 | Implementar `mavlink_bridge.py` (conexión real) | P0 | 🔴 | [ ] | | Conectar a DJI Matrice vía MAVLink |
| 2.2.2 | Modo simulación vs modo real (switch en config) | P0 | 🟡 | [ ] | | `mode: simulation` o `mode: production` |
| 2.2.3 | Buffer local si se corta internet (SQLite local) | P0 | 🟡 | [ ] | | 30 minutos de autonomía |
| 2.2.4 | Failsafe: "Return to Launch" si pérdida de enlace C2 | P0 | 🟡 | [ ] | | 102.17.3 - detectar y ordenar RTL |
| 2.2.5 | **CHECKPOINT:** Simulador y dron real intercambiables | P0 | 🔴 | [ ] | | Probar con dron de Uali si es posible |
| 2.2.6 | Latencia de alerta < 500ms (medir y documentar) | P0 | 🟡 | [ ] | | Logging de tiempos |

---

## Fase 2.3: SORA Lite (Gestión de Riesgos Simplificada)

| ID | Tarea | Prioridad | Dificultad | Estado | Asignado | Notas |
|----|-------|-----------|------------|--------|----------|-------|
| 2.3.1 | Crear wizard de 5 preguntas (no 7 pasos full) | P0 | 🟡 | [ ] | | "¿Dónde volás? ¿Cuántos drones? ¿Sobre personas?" |
| 2.3.2 | Calcular "nivel de riesgo" simple: Bajo/Medio/Alto | P0 | 🟢 | [ ] | | No SAIL completo todavía |
| 2.3.3 | Si riesgo = Alto, requerir aprobación supervisor | P0 | 🟢 | [ ] | | Workflow simple de aprobación |
| 2.3.4 | Guardar evaluación de riesgo en base de datos | P0 | 🟢 | [ ] | | Traza para ANAC después |
| 2.3.5 | **CHECKPOINT:** Antes de volar, completar wizard de riesgo | P0 | 🟢 | [ ] | | No dejar volar sin completar |

---

## Fase 2.4: Pre-Vuelo Digital (8 Ítems 102.17)

| ID | Tarea | Prioridad | Dificultad | Estado | Asignado | Notas |
|----|-------|-----------|------------|--------|----------|-------|
| 2.4.1 | Checklist digital: "Confirmo que..." (8 ítems) | P0 | 🟢 | [ ] | | Checkbox manual, no valida ANAC todavía |
| 2.4.2 | Ítem 1: Matrícula del dron (ingreso manual) | P0 | 🟢 | [ ] | | Texto libre, validación visual |
| 2.4.3 | Ítem 2: Licencia del piloto (foto/upload) | P0 | 🟢 | [ ] | | Guardar imagen, no validar contra ANAC |
| 2.4.4 | Ítem 3: Área inspeccionada (foto georreferenciada) | P0 | 🟡 | [ ] | | App móvil simple o formulario web |
| 2.4.5 | Ítem 4-8: Declaraciones, mantenimiento, seguro, RF | P1 | 🟢 | [ ] | | Checkboxes + comentarios |
| 2.4.6 | **CHECKPOINT:** No se puede iniciar vuelo sin checklist completo | P0 | 🟢 | [ ] | | Bloqueo en UI |
| 2.4.7 | Guardar checklist firmado digitalmente (para auditoría) | P1 | 🟢 | [ ] | | Timestamp + usuario |

---

## Fase 2.5: Dashboard Profesional

| ID | Tarea | Prioridad | Dificultad | Estado | Asignado | Notas |
|----|-------|-----------|------------|--------|----------|-------|
| 2.5.1 | Mejorar UI: modo claro/oscuro, responsive | P1 | 🟢 | [ ] | | Tailwind o Bootstrap |
| 2.5.2 | Panel de alertas con sonido y notificación push | P0 | 🟡 | [ ] | | No solo visual, también auditiva |
| 2.5.3 | Historial de vuelos: ver trayectorias pasadas | P1 | 🟢 | [ ] | | Replay de vuelo |
| 2.5.4 | Métricas: tiempo de vuelo, distancia, alertas generadas | P1 | 🟢 | [ ] | | Dashboard analítico simple |
| 2.5.5 | **CHECKPOINT:** Operador puede usar sin mi ayuda | P0 | 🔴 | [ ] | | Test de usabilidad con Uali |

---

## Fase 2.6: Escenarios de Cliente

| ID | Tarea | Prioridad | Dificultad | Estado | Asignado | Notas |
|----|-------|-----------|------------|--------|----------|-------|
| 2.6.1 | Reunión con Uali: entender operación real de ductos | P0 | 🟢 | [ ] | | Tomar notas, grabar si permiten |
| 2.6.2 | Documentar: flujo de trabajo actual de Uali | P0 | 🟢 | [ ] | | `docs/05-operaciones-cliente/uali-flujo.md` |
| 2.6.3 | Crear escenario "inspección de ductos" en simulador | P0 | 🟡 | [ ] | | Rutas paralelas, 3 drones, 2km |
| 2.6.4 | Reunión con Ministerio: entender flota de 24 drones | P0 | 🟢 | [ ] | | Modelos, capacidades, necesidades |
| 2.6.5 | Crear escenario "búsqueda y rescate" (patrón grid) | P0 | 🟡 | [ ] | | Simulacro de Ministerio |
| 2.6.6 | **CHECKPOINT:** Escenarios validados con clientes | P0 | 🔴 | [ ] | | "Sí, esto se parece a lo que hacemos" |

---

## Fase 2.7: Documentación para Cliente (no para ANAC todavía)

| ID | Tarea | Prioridad | Dificultad | Estado | Asignado | Notas |
|----|-------|-----------|------------|--------|----------|-------|
| 2.7.1 | `PILOTO-UALI.md`: guía específica para Uali | P0 | 🟢 | [ ] | | Instalación, operación, troubleshooting |
| 2.7.2 | `PILOTO-MINISTERIO.md`: guía específica para Ministerio | P0 | 🟢 | [ ] | | Multi-fuerza, emergencias |
| 2.7.3 | Video tutorial: "Cómo usar el sistema" (10 min) | P1 | 🟢 | [ ] | | Para entrenar operadores |
| 2.7.4 | **CHECKPOINT:** Cliente puede operar solo con la guía | P0 | 🔴 | [ ] | | Test sin mi intervención |

---

## Fase 2.8: Pruebas en Campo (Con Dron Real)

| ID | Tarea | Prioridad | Dificultad | Estado | Asignado | Notas |
|----|-------|-----------|------------|--------|----------|-------|
| 2.8.1 | Acordar fecha de prueba con Uali (1 dron, área controlada) | P0 | 🔴 | [ ] | | Carta de intención o acuerdo verbal |
| 2.8.2 | Preparar kit de prueba: laptop, router 4G, powerbank | P0 | 🟢 | [ ] | | Checklist físico de hardware |
| 2.8.3 | Ejecutar prueba: 30 minutos de vuelo monitoreado | P0 | 🔴 | [ ] | | Grabar video, tomar notas |
| 2.8.4 | Documentar problemas encontrados y soluciones | P0 | 🟢 | [ ] | | `docs/05-operaciones-cliente/prueba-uali-2026-03-xx.md` |
| 2.8.5 | Simulacro con Ministerio (1 día, 2-3 drones) | P0 | 🔴 | [ ] | | Escenario búsqueda persona |
| 2.8.6 | **CHECKPOINT:** Cliente dice "esto nos sirve, queremos seguir" | P0 | 🔴 | [ ] | | Si NO → iterar hasta que sí |

---

## Fase 2.9: Cierre de Nivel 2 (Producto Piloto Validado)

| ID | Tarea | Prioridad | Dificultad | Estado | Asignado | Notas |
|----|-------|-----------|------------|--------|----------|-------|
| 2.9.1 | Compilación: Docker build exitoso en máquina cliente | P0 | 🟡 | [ ] | | Probar en laptop de Uali |
| 2.9.2 | Tests: cobertura > 60% en módulos críticos | P1 | 🟡 | [ ] | | pytest, jest |
| 2.9.3 | Documentación: MOE simplificado de 10 páginas | P0 | 🔴 | [ ] | | Para uso interno, no oficial ANAC |
| 2.9.4 | Documentación: SORA básico en Excel funcional | P0 | 🟡 | [ ] | | Calcular GRC/ARC manualmente |
| 2.9.5 | Tag Git: `v0.2.0-pilot` | P0 | 🟢 | [ ] | | |
| 2.9.6 | **DECISIÓN:** ¿Vamos por autorización ANAC (Nivel 3)? | P0 | 🔴 | [ ] | | Requiere inversión, tiempo, abogado |

---

### Checklist de Cierre Nivel 2

- [ ] **Funcional:** Sistema opera con 1-2 drones reales de Uali
- [ ] **Validación cliente:** Uali y/o Ministerio usaron en campo y quieren más
- [ ] **Documentación:** Guías específicas por cliente, MOE simplificado, SORA básico
- [ ] **Normativa:** Checklist pre-vuelo 8 ítems, SORA Lite, trazabilidad de operaciones
- [ ] **Pruebas:** Cobertura > 60%, funcionamiento en campo verificado
- [ ] **Punto de restauración:** Tag `v0.2.0-pilot` creado
- [ ] **Decisión estratégica:** Compromiso de recursos para Nivel 3 (formalización ANAC)

---

# NIVEL 3: "PRODUCTO FORMAL" (Semanas 15-26)
## Objetivo: Cumplimiento ANAC, autorización operacional

> **Mentalidad:** "Ahora sí, juego en serio. Necesito abogado, contador, y cumplir cada coma del 102."  
> **Éxito:** Autorización operacional de ANAC en mano, contratos firmados.

---

## Fase 3.1: Infraestructura Profesional

| ID | Tarea | Prioridad | Dificultad | Estado | Asignado | Notas |
|----|-------|-----------|------------|--------|----------|-------|
| 3.1.1 | Reestructurar a proyecto profesional (eliminar `level-X`) | P0 | 🟢 | [ ] | | Estructura final limpia |
| 3.1.2 | Implementar CI/CD con GitHub Actions | P0 | 🟡 | [ ] | | Tests automáticos en PR |
| 3.1.3 | Setup PostgreSQL producción con backups | P0 | 🟡 | [ ] | | |
| 3.1.4 | Implementar Redis para caché en producción | P0 | 🟡 | [ ] | | |
| 3.1.5 | **CHECKPOINT:** Deploy en servidor cloud (AWS/DigitalOcean) | P0 | 🔴 | [ ] | | |

---

## Fase 3.2: Cumplimiento Total 102.17 (8 Componentes MOE)

| ID | Tarea | Prioridad | Dificultad | Estado | Asignado | Notas |
|----|-------|-----------|------------|--------|----------|-------|
| 3.2.1 | Componente 1: Procedimientos despegue/aterrizaje digitalizados | P0 | 🟡 | [ ] | | Checklist obligatorio, no bypass |
| 3.2.2 | Componente 2: Procedimientos en ruta completos | P0 | 🟢 | [ ] | | Navegación, control, separación |
| 3.2.3 | Componente 3: Pérdida de enlace C2 con failsafe automático | P0 | 🟡 | [ ] | | Detectar en <5s, RTL automático |
| 3.2.4 | Componente 4: Botón de aborto de emergencia con logging | P0 | 🟢 | [ ] | | Kill switch remoto, auditoría |
| 3.2.5 | Componente 5: Evaluación de zona con obstáculos 3D | P0 | 🔴 | [ ] | | Integración LIDAR/fotogrametría |
| 3.2.6 | Componente 6: **SORA completo** con cálculo automático GRC/ARC/SAIL | P0 | 🔴 | [ ] | | Motor SORA, wizard 7 pasos |
| 3.2.7 | Componente 7: Designación de responsables con roles | P0 | 🟡 | [ ] | | Piloto al mando, observadores, cadena de comando |
| 3.2.8 | Componente 8: Gestión de competencias y certificaciones | P0 | 🟡 | [ ] | | Tracking de horas, vencimientos |
| 3.2.9 | **CHECKPOINT:** Auditoría interna: ¿cumplo los 8 componentes? | P0 | 🔴 | [ ] | | Checklist de trazabilidad |

---

## Fase 3.3: Integración ANAC (Validaciones Automáticas)

| ID | Tarea | Prioridad | Dificultad | Estado | Asignado | Notas |
|----|-------|-----------|------------|--------|----------|-------|
| 3.3.1 | Solicitar API de consulta de licencias a ANAC | P0 | ⚫ | [ ] | | Contactar: normaer@anac.gov.ar |
| 3.3.2 | Implementar validación de matrícula en registro aeronaves | P0 | 🔴 | [ ] | | Query a base ANAC |
| 3.3.3 | Implementar validación de licencia + CMA vigente | P0 | 🔴 | [ ] | | Bloqueo automático si vencido |
| 3.3.4 | Implementar control de habilitaciones (VLOS, BVLOS, etc.) | P0 | 🔴 | [ ] | | |
| 3.3.5 | Lista de pilotos suspendidos (actualización diaria) | P0 | 🔴 | [ ] | | |
| 3.3.6 | **CHECKPOINT:** No se puede operar sin licencia válida ANAC | P0 | 🔴 | [ ] | | |

---

## Fase 3.4: Integración EANA

| ID | Tarea | Prioridad | Dificultad | Estado | Asignado | Notas |
|----|-------|-----------|------------|--------|----------|-------|
| 3.4.1 | Reunión con EANA (Área REA: reacentral@eana.com.ar) | P0 | ⚫ | [ ] | | Presentar proyecto, carta de intención |
| 3.4.2 | Firmar convenio marco de cooperación | P0 | ⚫ | [ ] | | Legal requerido |
| 3.4.3 | Implementar notificación automática de operaciones a EANA | P0 | 🔴 | [ ] | | API SIETA o protocolo establecido |
| 3.4.4 | Recibir restricciones de espacio aéreo de EANA (NOTAMs) | P0 | 🔴 | [ ] | | Geocercas dinámicas |
| 3.4.5 | **CHECKPOINT:** Coordinación EANA funcionando en prueba | P0 | 🔴 | [ ] | | |

---

## Fase 3.5: Seguridad y Compliance Avanzado

| ID | Tarea | Prioridad | Dificultad | Estado | Asignado | Notas |
|----|-------|-----------|------------|--------|----------|-------|
| 3.5.1 | Implementar ISO 27001 básico | P1 | 🔴 | [ ] | | Políticas, controles, auditoría |
| 3.5.2 | Seguridad cibernética DO-278A (software ground ATM) | P1 | ⚫ | [ ] | | Si aplica a U-space |
| 3.5.3 | Penetration testing por tercero independiente | P0 | 🔴 | [ ] | | |
| 3.5.4 | Seguros validados automáticamente (pólizas) | P0 | 🟡 | [ ] | | Upload + alertas de vencimiento |
| 3.5.5 | Logging inmutable de operaciones (auditoría ANAC) | P0 | 🟡 | [ ] | | Append-only, firmado |

---

## Fase 3.6: Documentación para ANAC

| ID | Tarea | Prioridad | Dificultad | Estado | Asignado | Notas |
|----|-------|-----------|------------|--------|----------|-------|
| 3.6.1 | MOE (Manual de Operaciones del Explotador) completo | P0 | ⚫ | [ ] | | 50+ páginas, profesional |
| 3.6.2 | Sistema de Gestión de Riesgos (SGR) documentado | P0 | ⚫ | [ ] | | Procedimientos, responsables |
| 3.6.3 | Matriz de trazabilidad: cada requisito 102 → código/evidencia | P0 | 🔴 | [ ] | | Para auditoría ANAC |
| 3.6.4 | Especificaciones técnicas del sistema U-space | P0 | 🔴 | [ ] | | Arquitectura, latencias, seguridad |
| 3.6.5 | Plan de contingencia (cuando el sistema falla) | P0 | 🟡 | [ ] | | |
| 3.6.6 | **CHECKPOINT:** Documentación completa, revisada por abogado | P0 | ⚫ | [ ] | | |

---

## Fase 3.7: Trámite ANAC

| ID | Tarea | Prioridad | Dificultad | Estado | Asignado | Notas |
|----|-------|-----------|------------|--------|----------|-------|
| 3.7.1 | Constituir empresa SAS en Neuquén (si no hecho) | P0 | 🟡 | [ ] | | Abogado, contador |
| 3.7.2 | Preparar expediente: formularios ANAC + documentación | P0 | ⚫ | [ ] | | |
| 3.7.3 | Presentar en Mesa de Entradas ANAC (Buenos Aires) | P0 | ⚫ | [ ] | | O delegar a gestor |
| 3.7.4 | Pagar tasas (referencia: $57.000 ARS) | P0 | 🟢 | [ ] | | |
| 3.7.5 | Responder observaciones de ANAC (iterar) | P0 | ⚫ | [ ] | | Tiempo: 3-6 meses |
| 3.7.6 | Auditoría técnica ANAC (visita a Neuquén) | P0 | ⚫ | [ ] | | Preparar demo, documentos |
| 3.7.7 | **CHECKPOINT:** Obtener autorización operacional | P0 | ⚫ | [ ] | | 🎉 Meta final |

---

## Fase 3.8: Cierre y Comercialización

| ID | Tarea | Prioridad | Dificultad | Estado | Asignado | Notas |
|----|-------|-----------|------------|--------|----------|-------|
| 3.8.1 | Firmar contrato comercial con Uali | P1 | ⚫ | [ ] | | |
| 3.8.2 | Firmar contrato comercial con Ministerio | P1 | ⚫ | [ ] | | |
| 3.8.3 | Documentación final: user guides, admin guides | P1 | 🟡 | [ ] | | |
| 3.8.4 | Tag Git: `v1.0.0` | P0 | 🟢 | [ ] | | Primera versión estable |
| 3.8.5 | **CELEBRAR:** Primer sistema U-space autorizado en Argentina | P0 | 🟢 | [ ] | | 🚀🚀🚀 |

---

### Checklist de Cierre Nivel 3

- [ ] **Autorización:** Resolución ANAC de autorización operacional en mano
- [ ] **Contratos:** Acuerdos comerciales firmados con clientes
- [ ] **Técnico:** Sistema en producción estable, cumpliendo 102.17 completo
- [ ] **Seguridad:** ISO 27001, pentest, logging inmutable
- [ ] **Integraciones:** ANAC (licencias), EANA (coordinación)
- [ ] **Documentación:** MOE, SGR, trazabilidad completa
- [ ] **Punto de restauración:** Tag `v1.0.0` - Producto final

---

# 📊 RESUMEN DE TAREAS POR NIVEL

| Nivel | Total Tareas | 🟢 Fácil | 🟡 Medio | 🔴 Difícil | ⚫ Muy Difícil | Checkpoints Críticos |
|-------|-------------|----------|----------|------------|---------------|---------------------|
| **0** | 17 | 60% | 30% | 10% | 0% | Ver MAVLink, explicar 5 términos |
| **1** | 33 | 40% | 40% | 20% | 0% | Alerta <1s, demo video, cliente interesado |
| **2** | 40 | 20% | 50% | 30% | 0% | Dron real funciona, cliente dice "sirve" |
| **3** | 42 | 10% | 30% | 40% | 20% | Autorización ANAC, contratos firmados |
| **TOTAL** | **132** | - | - | - | - | |

---

# 🎯 DECISIONES DE SEGURIDAD (Cuándo parar/ajustar)

| Situación | Decisión | Acción Inmediata |
|-----------|----------|------------------|
| Nivel 0, tarea 0.1.3 no funciona | **PARAR** | No avanzar hasta ver MAVLink. Pedir ayuda en foros ArduPilot. |
| Nivel 1, latencia > 2 segundos | **AJUSTAR** | Simplificar algoritmo. No usar ML. Usar distancia euclidiana simple. |
| Nivel 2, cliente no quiere probar | **PIVOTAR** | Entender por qué. ¿Falta funcionalidad? ¿Precio? ¿No ven valor? |
| Nivel 3, ANAC rechaza primera vez | **ITERAR** | Corregir observaciones. No rendirse. Es normal en trámites ANAC. |
| Cualquier nivel, 3 tareas 🔴 seguidas | **PEDIR AYUDA** | Mentor, comunidad ArduPilot/PX4, consultor aeronáutico. |
| Nivel 2, no hay presupuesto para Nivel 3 | **DOCUMENTAR** | Guardar todo. Buscar inversor/ANIDE/financiamiento. No perder el trabajo. |

---

# 📚 RECURSOS POR NIVEL

## Nivel 0 - Fundamentos
- [ArduPilot SITL](https://ardupilot.org/dev/docs/sitl-simulator-software-in-the-loop.html)
- [FastAPI Tutorial](https://fastapi.tiangolo.com/tutorial/)
- [MAVLink Developer Guide](https://mavlink.io/en/)
- [Python MAVLink](https://github.com/ArduPilot/pymavlink)

## Nivel 1 - MVP
- [Leaflet.js Examples](https://leafletjs.com/examples.html)
- [SQLite Python](https://docs.python.org/3/library/sqlite3.html)
- [Docker Compose Getting Started](https://docs.docker.com/compose/gettingstarted/)
- Resumen 102.17 (preparado en este documento)

## Nivel 2 - Piloto
- [PostgreSQL Tutorial](https://www.postgresqltutorial.com/)
- [Socket.io](https://socket.io/get-started/chat)
- [React/ Vue.js](https://vuejs.org/guide/introduction.html) (para dashboard)
- [DJI SDK](https://developer.dji.com/) (para conexión real)

## Nivel 3 - Formal
- Contacto ANAC: normaer@anac.gov.ar
- Contacto EANA: reacentral@eana.com.ar
- Abogado especializado aeronáutico (recomendado)
- Consultor SORA/102 (si presupuesto permite)
- [EASA U-space](https://www.easa.europa.eu/en/domains/general-aviation/drones/unmanned-aircraft-systems-u-space-regulatory-framework)

---

# 🔄 PROCESO DE CIERRE DE FASE (Template)

Para cada fase, crear un Pull Request con:

```markdown
## Fase X.Y: [Nombre]

### Checklist de Cierre

#### Compilación
- [ ] Python: `py_compile` sin errores
- [ ] TypeScript: `tsc --noEmit` sin errores  
- [ ] Docker: `docker build` exitoso

#### Tests
- [ ] Cobertura > umbral del nivel (0: N/A, 1: 50%, 2: 60%, 3: 80%)
- [ ] Todos los tests pasan

#### Documentación
- [ ] README actualizado
- [ ] Glosario actualizado (nuevos términos aprendidos)
- [ ] Diario de aprendizaje: "Qué funcionó, qué no, qué aprendí"

#### Validación
- [ ] Checkpoints de la fase completados
- [ ] Decisión de continuar/ajustar/parar documentada

#### Punto de Restauración
- [ ] Tag Git creado y pusheado
- [ ] Release notes (aunque sea breve)
```

---

# 📝 NOTAS FINALES

## Para el Desarrollador (Tú)

1. **No te apures.** Es mejor entender bien el Nivel 0 que construir mal el Nivel 3.
2. **Documenta mientras aprendés.** Tu "yo del futuro" te lo agradecerá.
3. **Mostrá progreso cada 2 semanas.** Feedback temprano evita desperdicio.
4. **Pedí ayuda sin vergüenza.** La comunidad aeronáutica es colaboradora.
5. **Celebrá los checkpoints.** Son hitos reales, no solo tareas.

## Para el Proyecto

- Este TASKS.md es un **documento vivo**. Actualizar semanalmente.
- Las prioridades P0 son **bloqueantes**. No negociables.
- Las fechas son **estimaciones**. Ajustar según realidad.
- El objetivo final es **autorización ANAC + contratos comerciales**, no solo código.

---

**Última actualización:** 2026-03-06  
**Próxima revisión:** Al completar Nivel 0  
**Responsable de mantenimiento:** [Tu nombre aquí]  
**Contacto soporte:** [Tu email aquí]

---

*"El mejor momento para plantar un árbol fue hace 20 años. El segundo mejor momento es ahora."*  
— Proverbio chino

*"El mejor momento para empezar un sistema U-space fue cuando salió la Res. 550/2025. El segundo mejor momento es ahora."*  
— Adaptado para este proyecto 🚀
