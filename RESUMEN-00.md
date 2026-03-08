# 📋 RESUMEN-00.md - Contexto Proyecto Drone Control System Neuquén

> **Uso:** Copiar al inicio de nuevas conversaciones con IA  
> **Proyecto:** Sistema de Control Aéreo para Drones (U-space/USSP)  
> **Ubicación:** Neuquén, Argentina - Vaca Muerta  
> **Fecha de contexto:** 2026-03-06  
> **Versión:** 1.0.0 - Resumen Ejecutivo

---

## 🎯 ESENCIA DEL PROYECTO (30 segundos)

**Qué construimos:** Plataforma digital que gestiona tráfico de drones para evitar colisiones, especialmente en Vaca Muerta (industria oil & gas) y operaciones de seguridad pública.

**Para quién:** 
- **Uali:** Startup de inspección de ductos con drones + IA (clientes YPF, Shell, etc.)
- **Ministerio de Seguridad de Neuquén:** Flota de 24 drones (búsqueda, rescate, incendios)

**Por qué ahora:** Resolución 550/2025 de ANAC (agosto 2025) abrió el mercado a operaciones BVLOS (más allá de línea de vista), creando ventana de oportunidad para primer proveedor local.

**Meta final:** Autorización operacional ANAC (Parte 102, Categoría Específica) + contratos comerciales.

---

## 📊 ESTRUCTURA DE DESARROLLO (4 Niveles)

| Nivel | Nombre | Semanas | Objetivo | Estado |
|-------|--------|---------|----------|--------|
| **0** | Hello Drone | 1-2 | Entender cómo se comunica un dron | 🎯 **LISTO PARA COMENZAR** |
| **1** | Mini U-Space (MVP) | 3-6 | Evitar colisiones entre 2-3 drones simulados | ⏳ Pendiente |
| **2** | Producto Piloto | 7-14 | Cliente prueba en campo (sin autorización ANAC) | ⏳ Pendiente |
| **3** | Producto Formal | 15-26 | Cumplimiento ANAC, autorización operacional | ⏳ Pendiente |

**Próxima tarea inmediata:** Nivel 0, Fase 0.1, Tarea 0.1.1 - Crear estructura `level-0-learning/`

---

## 🏗️ STACK TECNOLÓGICO DEFINIDO

### Capa de Borde (Tiempo Real <100ms)
- **Python 3.11+** + **FastAPI** (async/await)
- **WebSocket** para telemetría en vivo
- **Redis** para estado de drones activos
- **MAVLink** (pymavlink) para comunicación con drones
- **Algoritmo:** Detección de colisiones 3D (Haversine + altitud)

### Capa de Nube (Lógica de Negocio)
- **Node.js** + **Express** + **TypeScript**
- **PostgreSQL** para datos persistentes
- **API REST** para planificación de vuelos
- **SORA** (gestión de riesgos) - versión simplificada inicial

### Frontend (Dashboard Operador)
- **HTML/JavaScript** vanilla inicial
- **Leaflet.js** para mapas (open source, más simple que Google Maps)
- **WebSocket** para actualizaciones en tiempo real

### Infraestructura
- **Docker + Docker Compose** para desarrollo
- **GitHub Actions** para CI/CD (Nivel 3)
- **AWS/DigitalOcean** para producción (Nivel 3)

---

## 📋 NORMATIVA CLAVE (Resumen)

### Documentos Oficiales 
1. **Resolución ANAC 550/2025** - Nueva regulación drones (agosto 2025)
2. **RAAC Parte 102** - Categoría Específica (operaciones complejas)
3. **NQN_CONTEXTO_1.pdf** - Documento fuente del proyecto

### Requisitos críticos para autorización:
- **Parte 102.17:** Manual de Operaciones con 8 componentes
- **SORA:** Evaluación de riesgos (GRC × ARC = SAIL)
- **Integración EANA:** Coordinación con espacio aéreo controlado
- **Seguros:** Responsabilidad civil obligatoria

**Estado normativo:** Analizado, no implementado todavía. Se aborda en Nivel 2-3.

---

## 🎯 CLIENTES Y SUS NECESIDADES

### Uali (Sector Privado - Energía)
- **Operación:** Inspección de ductos, antorchas, baterías con drones + sensores (FLIR, LIDAR)
- **Dolor:** Gestión de múltiples drones en espacio congestionado sin coordinación
- **Escala:** 75 instalaciones por jornada, múltiples drones simultáneos
- **Necesidad:** Prevención de colisiones, coordinación de flotas, integración con plataforma IA existente

### Ministerio de Seguridad de Neuquén (Sector Público)
- **Flota:** 24 drones (Matrice 4T, DJI Dock 3)
- **Operaciones:** Búsqueda de personas, incendios, seguridad vial, control de fauna
- **Dolor:** En emergencias intervienen múltiples drones de distintas fuerzas sin coordinación centralizada
- **Necesidad:** Gestión multi-fuerza, respuesta de emergencia <3 min, coordinación en tiempo real

---

## 🚀 PRÓXIMAS TAREAS INMEDIATAS (Nivel 0)

### Fase 0.1: Laboratorio Personal
- [x] **0.1.1** Crear estructura `level-0-learning/` (4 carpetas)
- [ ] **0.1.2** Instalar ArduPilot SITL (simulador gratuito)
- [ ] **0.1.3** Levantar simulador, ver mensajes MAVLink en consola
- [ ] **0.1.4** Documentar "¿Qué es MAVLink?" en glosario
- [ ] **0.1.5** Crear `mavlink_echo.py` (primer script de conexión)
- [ ] **0.1.6** **CHECKPOINT:** ¿Veo coordenadas cambiando en tiempo real?

### Fase 0.2: Primer API
- [ ] **0.2.1** FastAPI "hola mundo"
- [ ] **0.2.2** Endpoint `POST /telemetry`
- [ ] **0.2.3** Script `drone_bot.py` que envíe telemetría falsa
- [ ] **0.2.4** Verificar datos llegan correctamente
- [ ] **0.2.5** **CHECKPOINT:** API + simulador funcionando juntos

### Fase 0.3: Documentación
- [ ] **0.3.1** Crear `docs/00-glosario/aeronautico.md` (20 términos)
- [ ] **0.3.2** Definir: VLOS, BVLOS, AG, AGL, RPA, RPAS, GCS
- [ ] **0.3.3** Crear `docs/00-glosario/tecnico.md`
- [ ] **0.3.4** Crear diario de aprendizaje semanal
- [ ] **0.3.5** **CHECKPOINT:** Explicar 5 términos sin mirar apuntes

### Cierre Nivel 0
- [ ] **0.4.1** Compilar sin errores
- [ ] **0.4.2** README con instrucciones claras
- [ ] **0.4.3** Tag Git: `v0.0.1-learning`
- [ ] **0.4.4** Decisión: ¿Entiendo cómo habla un dron?

---

## 📚 RECURSOS CLAVE (Links)

### Documentación Técnica
- [ArduPilot SITL](https://ardupilot.org/dev/docs/sitl-simulator-software-in-the-loop.html)
- [FastAPI Tutorial](https://fastapi.tiangolo.com/tutorial/)
- [MAVLink Developer Guide](https://mavlink.io/en/)
- [Leaflet.js](https://leafletjs.com/examples.html)

### Normativa
- ANAC: normaer@anac.gov.ar
- EANA: reacentral@eana.com.ar
- Resolución 550/2025: [ver PDF adjunto en conversación original]

### Comunidad
- Foros ArduPilot (ayuda MAVLink)
- Comunidad drones Argentina (Facebook/Discord)

---

## ⚠️ DECISIONES CRÍTICAS YA TOMADAS

1. **Arquitectura:** Híbrida Edge (tiempo real) + Cloud (lógica de negocio)
2. **Enfoque:** Pedagógico, progresivo, "aprender haciendo"
3. **Prioridad:** Funcionalidad MVP antes de cumplimiento normativo completo
4. **Cliente:** Validar con Uali/Ministerio antes de invertir en autorización ANAC
5. **Tecnología:** Python/FastAPI (conocido) + Node.js (aprender sobre la marcha)

---

## 🎯 MÉTRICAS DE ÉXITO POR NIVEL

| Nivel | Métrica de éxito | Cómo medir |
|-------|------------------|------------|
| 0 | Entiendo MAVLink | Explico el protocolo a alguien en 2 minutos |
| 1 | Alerta funciona | Video de 3 min, colisión evitada, latencia <1s |
| 2 | Cliente valida | Uali/Ministerio operan 1 dron real con mi sistema |
| 3 | Autorización ANAC | Resolución en mano, contratos firmados |

---

## 📝 NOTAS PARA EL DESARROLLADOR (Yo)

**Mi nivel actual:** Principiante en aeronáutica, experto en desarrollo software.

**Mi estrategia de aprendizaje:**
1. No saltear checkpoints - son mi seguro de calidad
2. Documentar mientras aprendo - "yo del futuro" me lo agradecerá
3. Mostrar progreso cada 2 semanas - feedback temprano evita desperdicio
4. Pedir ayuda sin vergüenza - la comunidad es colaboradora
5. Celebrar los checkpoints - son hitos reales

**Mi mayor riesgo:** Perderme en normativa antes de tener algo funcionando.
**Mi protección:** Seguir estrictamente el orden de niveles (0→1→2→3).

---

## 🔗 REFERENCIA A CONVERSACIÓN ORIGINAL

**Conversación completa:** [https://www.kimi.com/chat/19cb7e19-4fc2-803a-8000-0990e47f69e0]  
**Fecha:** 2026-03-06  
**Tema:** Creación de TASKS.md progresivo, análisis normativo 550/2025 + Parte 102, arquitectura técnica  
**Documentos generados:**
- TASKS.md (132 tareas, 4 niveles, 21 fases)
- Análisis detallado Resolución 550/2025
- Análisis completo RAAC Parte 102
- Implementación SORA (matriz de riesgos)
- Arquitectura técnica híbrida Edge+Cloud


**Última actualización:** 2026-03-06  
**Próxima revisión:** Al completar Nivel 0  
**Estado:** Listo para comenzar Tarea 0.1.1 🚀

---

*"El mejor momento para empezar fue cuando salió la Res. 550/2025. El segundo mejor momento es ahora."*
