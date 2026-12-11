# Priorización de Casos de Uso

---

Para planificar el desarrollo incremental de la plataforma de **Actividades Extracurriculares (UNEATLÁNTICO)**, se ha aplicado el método **MoSCoW** (*Must Have*, *Should Have*, *Could Have*, *Won't Have*).

El criterio principal de ordenación responde a las **dependencias funcionales y reglas de negocio** del sistema:

```text
Configuración de Catálogo ──▶ Gestión de Participantes ──▶ Evaluación y Cierre ──▶ Trámites y Certificados
```

---

## Resumen de Criterios (Método MoSCoW)

| Nivel | Categoría | Criterio aplicado al proyecto |
| :---: | :--- | :--- |
| **1** | **Must Have** *(Obligatorio)* | Casos de uso bloqueantes sin los cuales el sistema no puede operar ni completar el ciclo básico (crear actividad, inscribir alumnos, evaluar y consultar créditos). |
| **2** | **Should Have** *(Importante)* | Trámites oficiales del reglamento universitario (diplomas, certificados, convalidaciones) y operaciones de corrección sobre datos activos. |
| **3** | **Could Have** *(Deseable)* | Funcionalidades de conveniencia, reportes externos o resolución de casos excepcionales tras el cierre de actas. |
| **4** | **Won't Have** *(Descartado en esta fase)* | Funcionalidades fuera del alcance actual del proyecto (por ejemplo, autoinscripción directa del alumno o notificaciones automáticas por correo). |

---

## 1. Prioridad Alta — *Must Have* (Núcleo indispensable / MVP)

Constituyen el producto mínimo viable. Garantizan el control de acceso por roles y el flujo principal de gestión académica desde la creación de una actividad hasta el cálculo de créditos del estudiante.

| Actor | Caso de Uso | Justificación y Dependencias |
| :--- | :--- | :--- |
| **`Usuario`** | **Iniciar sesión** | Requisito base de autenticación y carga de interfaz según el perfil exclusivo (`Secretario`, `Organizador` o `Alumno`). |
| **`Usuario`** | **Cerrar sesión** | Requisito básico de seguridad para finalizar la sesión activa en la plataforma. |
| **`Secretario`** | **Gestionar categorías** | **Paso inicial obligatorio:** toda actividad debe pertenecer a una categoría con un tope máximo de créditos validables definido. |
| **`Secretario`** | **Crear actividad** | Da de alta las actividades en el catálogo oficial; sin este paso no existe flujo operativo en el sistema. |
| **`Secretario`** | **Gestionar roles de participación** | **Regla de negocio:** al crear una actividad es obligatorio definir al menos un rol con sus créditos y requisitos asociados. |
| **`Secretario`** | **Asignar organizador** | Vincula la actividad con el único responsable autorizado para gestionar sus participantes. |
| **`Secretario`** | **Consultar actividades** | Necesario para visualizar el catálogo oficial y supervisar las actividades dadas de alta. |
| **`Organizador`** | **Consultar actividades asignadas** | Vista principal del organizador al iniciar sesión; imprescindible para acceder a las actividades bajo su cargo. |
| **`Organizador`** | **Añadir miembro a actividad** | Permite inscribir alumnos en una actividad abierta (en estado inicial `en curso`). |
| **`Organizador`** | **Consultar participantes** | Necesario para listar los inscritos, sus roles, créditos asignados y estado de participación. |
| **`Organizador`** | **Validar requisitos de participación** | Califica a los alumnos como `apto` o `no apto`, consolidando los créditos obtenidos. |
| **`Secretario`** | **Cerrar actividad** | Finaliza la actividad y pasa al organizador a modo **solo lectura**, oficializando los resultados. |
| **`Alumno`** | **Consultar historial extracurricular** | Funcionalidad principal del estudiante para revisar sus actividades y el cálculo de créditos (acumulados, validables, canjeados y disponibles). |

---

## 2. Prioridad Media — *Should Have* (Trámites y Correcciones)

Completan el ciclo administrativo del reglamento universitario (emisión de documentos acreditativos y gestión de solicitudes de créditos) y permiten subsanar errores operativos mientras las actividades están abiertas.

| Actor | Caso de Uso | Justificación y Dependencias |
| :--- | :--- | :--- |
| **`Alumno`** | **Descargar diploma** | Depende de que el organizador haya calificado al alumno como `apto` en la actividad. |
| **`Alumno`** | **Solicitar acreditación de historial** | Permite pedir el certificado oficial de historial (precondición: tener $> 0\text{ ECTS}$ acumulados). |
| **`Alumno`** | **Solicitar convalidación de optativa** | Trámite central para el reconocimiento académico (precondición: disponer de al menos **$6\text{ ECTS}$ validables**). |
| **`Alumno`** | **Consultar estado de solicitudes** | Permite al alumno verificar si su trámite está `pendiente`, `aceptado` o `rechazado` (y conocer el motivo). |
| **`Secretario`** | **Consultar solicitudes** | Necesario para listar y filtrar por estado o tipo las peticiones enviadas por los alumnos. |
| **`Secretario`** | **Consultar historial de un alumno** | Precondición operativa para que Secretaría audite los créditos del estudiante antes de emitir un dictamen. |
| **`Secretario`** | **Resolver solicitud** | Completa el flujo administrativo; si aprueba una convalidación, descuenta **$6\text{ ECTS}$** del saldo disponible del alumno. |
| **`Alumno`** | **Descargar certificado de acreditación** | Depende de que Secretaría haya resuelto favorablemente la solicitud de acreditación de historial. |
| **`Secretario`** | **Editar o eliminar actividad** | Permite corregir datos de actividades abiertas o borrar aquellas sin participaciones cerradas. |
| **`Organizador`** | **Asignar rol de participación** | Permite modificar el rol de un alumno inscrito y recalcular sus créditos mientras la actividad sigue abierta. |
| **`Organizador`** | **Editar o eliminar miembro** | Permite corregir datos o dar de baja a un alumno inscrito por error antes del cierre de la actividad. |

---

## 3. Prioridad Baja — *Could Have* (Casos Excepcionales y Utilidades)

Aportan comodidad en la gestión diaria, facilitan la exportación de datos o resuelven situaciones extraordinarias, sin bloquear el funcionamiento normal del curso académico.

| Actor | Caso de Uso | Justificación y Dependencias |
| :--- | :--- | :--- |
| **`Usuario`** | **Consultar perfil** | Vista informativa de solo lectura con datos sincronizados desde los registros de la universidad. |
| **`Secretario`** | **Cambiar organizador** | Cubre el caso excepcional de relevo del responsable en mitad de una actividad abierta. |
| **`Secretario`** | **Modificar actividad cerrada** | Permite realizar correcciones excepcionales tras el cierre oficial del acta. |
| **`Organizador`** | **Exportar miembros a Excel** | Utilidad de reporte externo; la información ya es accesible desde la propia interfaz web. |
| **`Organizador`** | **Consultar actividades de otros cursos** | Consulta histórica en modo **solo lectura** de cursos anteriores; no afecta a la operativa del curso vigente. |

---

## Planificación por Iteraciones de Desarrollo

Con base en la priorización anterior, la implementación se estructura en **4 iteraciones incrementales**:

1. **Iteración 1 — Autenticación y Catálogo Base:**
   * Acceso al sistema (`Usuario`) y gestión completa de categorías, creación de actividades, definición de roles y asignación de organizadores (`Secretario`).
2. **Iteración 2 — Gestión de Participantes y Evaluación:**
   * Inscripción y gestión de alumnos (`Organizador`), validación de requisitos (`apto`/`no apto`), cierre de actividad (`Secretario`) y consulta del resumen de créditos (`Alumno`).
3. **Iteración 3 — Solicitudes y Documentación Oficial:**
   * Tramitación y resolución de solicitudes de acreditación y convalidación (`Alumno` y `Secretario`), junto con la generación y descarga de diplomas y certificados en PDF.
4. **Iteración 4 — Histórico y Casos Excepcionales:**
   * Exportación de listados a Excel, consulta de cursos académicos anteriores, cambio de organizador y edición excepcional de actividades cerradas.