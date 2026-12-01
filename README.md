## Reparto de Tareas y Planificación (Entrega: 11 de diciembre)

Para trabajar de forma equitativa (50% / 50%) y secuencial sin bloquearnos ni generar conflictos en GitHub, el desarrollo se divide en **dos fases consecutivas**:

| Fase | Responsable | Tareas Técnicas en Ada | Plazo |
| :--- | :--- | :--- | :--- |
| **Fase 1: Base, Recursos Compartidos y Entorno** | **Integrante 1** *(Creador del repo)* | • Crear repositorio en GitHub y estructura base (`.adb` / `.ads`).<br>• Implementar objetos protegidos / mecanismos de sincronización (siguiendo el esquema `SensorLectorP` y `ActuadorEscritorP`) para gestionar de forma segura las temperaturas (inicio: `1450º`) y el estado de las compuertas de los 3 reactores.<br>• Implementar la **tarea generadora de calor** (cada `2s` selecciona un reactor aleatorio entre `1..3` usando `Ada.Numerics.Discrete_Random` y suma `150º`).<br>• Subir la base compilando a `main` para habilitar la Fase 2. | **28 nov – 4 dic** |
| **Fase 2: Lógica de Reactores, Coordinación y Cierre** | **Integrante 2** | • Clonar/actualizar `main` con la infraestructura de la Fase 1 ya operativa.<br>• Implementar las **tareas de control de cada reactor** (muestreo periódico cada `2s` con retardo de lectura $\le 0.1\text{s}$; apertura de compuerta si $T \ge 1500º$ con retardo $\le 0.1\text{s}$; reducción de `50º/s` solo tras cumplirse el segundo completo; mantener abierta hasta bajar de `1500º`; alerta crítica si $T > 1750º$).<br>• Implementar las **3 tareas coordinadoras** (una por reactor) que reciben el aviso de actividad tras cada muestreo y emiten alerta si transcurren más de `3s` sin respuesta.<br>• Realizar pruebas finales de concurrencia, comentar el código y preparar el paquete de entrega. | **5 dic – 10 dic** |

* **11 de diciembre:** Revisión conjunta de la ejecución final y subida de la práctica.

---

## Relevo Fase 1 → Fase 2 (Base ya implementada)

La **Fase 1** está terminada y compilando en `main`. Esta es la estructura disponible en `AdaRyT/src/` para continuar con la **Fase 2**:

### 1. `reactores.ads` / `reactores.adb` — Recursos compartidos y reloj común
- `subtype Reactor_Id is Integer range 1..3;` — Tipo índice para los 3 reactores.
- `protected type Reactor` — Protege en exclusión mutua la temperatura (inicio `1450º`) y el estado de la compuerta (inicio `False` = cerrada):
  - `GetTemperatura return Integer`
  - `GetCompuerta return Boolean`
  - `SubirTemperatura (Temp : in Integer)`
  - `BajarTemperatura (Temp : in Integer)`
  - `SetCompuerta (Estado : in Boolean)`
- `Central : Reactores_Array;` — Array con los 3 reactores (`Central(1)`, `Central(2)`, `Central(3)`).
- `Instante_Inicio : Time := Clock;` — Instante común de arranque (`Ada.Real_Time`) para sincronizar los períodos de todas las tareas con `delay until`.

### 2. `sensor.ads` / `sensor.adb` — Lectura de reactores
- `LeerTemperatura (Id : in Reactor_Id) return Integer` — Simula el retardo máximo de `0.1s` y devuelve la temperatura actual del reactor `Id`.
- `LeerCompuerta (Id : in Reactor_Id) return Boolean` — Devuelve si la compuerta del reactor `Id` está abierta o cerrada.

### 3. `actuador.ads` / `actuador.adb` — Control de compuerta y refrigeración
- `AbrirCompuerta (Id : in Reactor_Id)` — Simula el retardo máximo de `0.1s` y abre la compuerta.
- `CerrarCompuerta (Id : in Reactor_Id)` — Simula el retardo máximo de `0.1s` y cierra la compuerta.
- `BajarTemperatura (Id : in Reactor_Id; Temp : in Integer)` — Reduce la temperatura del reactor `Id` en `Temp` grados (sin retardo de apertura/cierre; pensado para restar `50º` al cumplirse cada segundo completo abierta).

### 4. `main.adb` — Tarea generadora de calor
- Incluye `task Generador_Calor`, que cada `2s` exactos (con `delay until` desde `Instante_Inicio`) elige un reactor aleatorio en `1..3` con `Ada.Numerics.Discrete_Random` y le suma `150º`.

### Qué falta para Fase 2
- Añadir las **3 tareas de control de reactor** (muestreo cada `2s` con `Sensor.LeerTemperatura`, aviso a su coordinadora, apertura/cierre de compuerta con `Actuador` si $T \ge 1500º$, bajada de `50º` solo tras cumplirse cada segundo completo abierta, y mensaje de alerta si $T > 1750º$).
- Añadir las **3 tareas coordinadoras** (una por reactor) que esperen el aviso de actividad y lancen alerta si pasan más de `3s` sin recibirlo.
- Usar `Instante_Inicio` de `Reactores` como origen de todos los períodos (`delay until`).