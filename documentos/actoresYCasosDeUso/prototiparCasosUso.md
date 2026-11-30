# Prototipado de Casos de Uso 

## 1. Análisis de Interfaz por Actor

### Actor: `Organizador` (`CU-10`, `CU-11`, `CU-12`, `CU-13`, `CU-14`, `CU-15`)
* **¿Qué necesita la interfaz para permitir los casos de uso?** Una vista centrada en la actividad seleccionada donde pueda gestionar rápidamente altas, bajas, cambios de rol, validaciones (`APTO`/`NO_APTO`) y exportación del listado.
* **¿Qué elementos de interfaz son necesarios?** Cabecera de estado de actividad (abierta/cerrada), barra de acciones (añadir miembro, exportar a Excel), buscador por `dni`/`numeroCarnet`, tabla editable de participantes con selectores de `RolParticipacion` y estado, y selector de curso académico para consulta histórica.
* **¿Cómo se relacionan entre sí?** El selector de curso filtra las actividades; al abrir una actividad se carga su tabla de participantes; el cambio en el selector de rol actualiza inmediatamente la columna de `creditosAsignados`.
* **¿Cómo se usarán en distintos casos?** La misma vista de detalle de actividad sirve para `CU-10` (botón de alta), `CU-11`/`CU-12`/`CU-13` (edición en línea sobre la tabla), `CU-14` (botón de exportación) y `CU-15` (misma pantalla en modo solo lectura para cursos anteriores).
* **¿Qué aspecto tienen y cómo se manipulan?** Diseño tabular limpio con indicadores de estado por color (verde `APTO`, rojo `NO_APTO`, gris `EN_CURSO`). Se manipula mediante selección directa en desplegables, campos de texto de búsqueda y botones de confirmación.

#### Boceto de Constelación de Elementos — Gestión de Participantes (`Organizador`)
```text
+-----------------------------------------------------------------------------------+
| UNEATLÁNTICO | Gestión Extracurricular          [Organizador: Laura Gómez] [Salir] |
+-----------------------------------------------------------------------------------+
| < Mis Actividades | Curso: [ 2025-2026 (Actual) v ]                               |
|                                                                                   |
| ACTIVIDAD: Torneo Universitario de Debate 2026        Estado: [ ABIERTA ]         |
| Categoría: Cultural y Universitaria (Tope máx: 3.0 ECTS)                          |
+-----------------------------------------------------------------------------------+
| [ + Añadir Miembro ]                                        [ Exportar a Excel ]  |
|                                                                                   |
| Buscar alumno (DNI / Carnet / Nombre): [______________________]  [ Filtrar ]      |
|                                                                                   |
| +------------+------------------------+-------------------+----------+----------+ |
| | DNI/Carnet | Alumno                 | Rol Participación | Créditos | Estado   | |
| +------------+------------------------+-------------------+----------+----------+ |
| | 72194820A  | Martín Pérez, Carlos   | [ Orador      v ] | 1.5 ECTS | [APTO v] | |
| | 72049182B  | Ruiz Castro, Elena     | [ Coordinador v ] | 2.0 ECTS | [APTO v] | |
| | 72391044C  | Díaz Soto, Javier      | [ Asistente   v ] | 0.5 ECTS | [NO_APTO]| |
| +------------+------------------------+-------------------+----------+----------+ |
|                                                                                   |
|                                                      [ Guardar Validaciones ]     |
+-----------------------------------------------------------------------------------+
```

---

### Actor: `Alumno` (`CU-16`, `CU-17`, `CU-18`, `CU-19`)
* **¿Qué necesita la interfaz para permitir los casos de uso?** Un panel resumen claro que muestre el cálculo de créditos (brutos, validables tras topes, canjeados y disponibles), acciones directas para tramitar solicitudes y el listado de sus participaciones con acceso a diplomas.
* **¿Qué elementos de interfaz son necesarios?** Tarjetas de indicadores de créditos (KPIs), botones de solicitud condicionales (habilitados/deshabilitados según reglas de negocio), filtros por curso y categoría, y tabla de participaciones con enlace de descarga de diploma.
* **¿Cómo se relacionan entre sí?** Los filtros actualizan la tabla de participaciones sin alterar los totales globales de las tarjetas superiores; el valor de la tarjeta "DISPONIBLES" gobierna la habilitación del botón de convalidación de optativa.
* **¿Cómo se usarán en distintos casos?** Desde esta única pantalla base (`CU-16`) se disparan `CU-17` (descarga de diploma por fila `APTO`), `CU-18` (solicitud de acreditación) y `CU-19` (solicitud de convalidación de optativa).
* **¿Qué aspecto tienen y cómo se manipulan?** Tarjetas numéricas destacadas en la zona superior y tabla cronológica inferior. El usuario manipula desplegables de filtro y pulsa botones de acción o descarga de PDF.

#### Boceto de Constelación de Elementos — Portal del Estudiante (`Alumno`)
```text
+-----------------------------------------------------------------------------------+
| UNEATLÁNTICO | Portal del Estudiante            [Alumno: Carlos Martín]  [Salir]  |
+-----------------------------------------------------------------------------------+
| MI HISTORIAL EXTRACURRICULAR                                                      |
|                                                                                   |
| +--------------------+--------------------+-------------------+-----------------+ |
| | Créditos Brutos    | Validables (Topes) | Canjeados         | DISPONIBLES     | |
| |     7.5 ECTS       |     6.5 ECTS       |     0.0 ECTS      |    6.5 ECTS     | |
| +--------------------+--------------------+-------------------+-----------------+ |
|                                                                                   |
| [ Solicitar Acreditación Historial ]   [ Solicitar Convalidación Optativa (6 ECTS)]|
|                                        *(Habilitado: dispones de >= 6.0 ECTS)*    |
+-----------------------------------------------------------------------------------+
| Filtros: Curso [ Todos v ]   Categoría [ Todas v ]                                |
|                                                                                   |
| +-----------------------------------+--------------+---------+--------+---------+ |
| | Actividad                         | Categoría    | Rol     | Estado | Diploma | |
| +-----------------------------------+--------------+---------+--------+---------+ |
| | Torneo Universitario de Debate    | Cultural     | Orador  | APTO   | [ PDF ] | |
| | Voluntariado Banco de Alimentos   | Solidaria    | Volunt. | APTO   | [ PDF ] | |
| | Taller de Oratoria Avanzada       | Formativa    | Alumno  | EN_CUR |   --    | |
| +-----------------------------------+--------------+---------+--------+---------+ |
+-----------------------------------------------------------------------------------+
```

---

### Actor: `Secretario` (`CU-03` a `CU-09`)
* **¿Qué necesita la interfaz para permitir los casos de uso?** Un menú de navegación administrativa con acceso al catálogo de actividades, gestión de organizadores y bandeja de solicitudes pendientes con vista de expediente completo.
* **¿Qué elementos de interfaz son necesarios?** Barra de navegación por módulos con contador de pendientes, panel de detalle de solicitud, desglose de verificación de topes por categoría, campo de texto para motivo de rechazo y botones de decisión administrativa.
* **¿Cómo se relacionan entre sí?** Al seleccionar una solicitud de la bandeja se carga automáticamente el desglose del historial del alumno; la decisión final actualiza el contador de pendientes y el saldo del alumno.
* **¿Cómo se usarán en distintos casos?** El componente de desglose del historial se reutiliza tanto en `CU-08` (consulta de expedientes) como en `CU-09` (resolución de solicitudes).
* **¿Qué aspecto tienen y cómo se manipulan?** Estructura maestro-detalle con énfasis visual en el impacto sobre el saldo de créditos (`Saldo actual -> Saldo tras aprobación`). Se manipula mediante pestañas, escritura de texto en caso de rechazo y botones de confirmación explícita.

#### Boceto de Constelación de Elementos — Resolución de Solicitudes (`Secretario`)
```text
+-----------------------------------------------------------------------------------+
| UNEATLÁNTICO | Administración Académica         [Secretario: Ana Vidal]  [Salir]  |
+-----------------------------------------------------------------------------------+
| Catálogo Actividades | Organizadores | [> Bandeja de Solicitudes (3 Pendientes)]  |
+-----------------------------------------------------------------------------------+
| EXPEDIENTE DE SOLICITUD #SOL-2026-089                                             |
|                                                                                   |
| Solicitante: Carlos Martín Pérez (DNI: 72194820A)                                 |
| Tipo Trámite: CONVALIDACIÓN DE OPTATIVA (6.0 ECTS)   | Fecha: 29/11/2026          |
| Saldo Validable Actual: 6.5 ECTS  --->  Saldo tras aprobación: 0.5 ECTS           |
|                                                                                   |
| Desglose por Categoría (Verificación de Topes):                                   |
|  * Cultural y Universitaria: 3.0 ECTS (Tope: 3.0) -> Computan: 3.0 ECTS           |
|  * Solidaria y Cooperación:  3.5 ECTS (Tope: 4.0) -> Computan: 3.5 ECTS           |
|                                                                                   |
| Decisión Administrativa:                                                          |
|  Motivo (obligatorio en caso de rechazo):                                         |
|  +-----------------------------------------------------------------------------+  |
|  |                                                                             |  |
|  +-----------------------------------------------------------------------------+  |
|                                                                                   |
|                     [ Rechazar Solicitud ]     [ Aceptar y Descontar 6.0 ECTS ]   |
+-----------------------------------------------------------------------------------+
```
