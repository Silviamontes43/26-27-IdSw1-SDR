# Actores y Casos de Uso
---
|Actividades extracurriculares|
|:-:|
|![Actores y Casos de Uso — Dimensión Proyecto](https://github.com/Silviamontes43/26-27-IdSw1-SDR/blob/main/images/diagramaCasosDeUso.svg)|
|<div align=right><sup><i>[Código fuente](https://github.com/Silviamontes43/26-27-IdSw1-SDR/blob/main/modelosUML/diagramaCasosDeUso.puml)</i></sup></div>|



## Actor Abstracto: `Usuario`

Representa a cualquier persona de la universidad autenticada en la plataforma (identificada por `dni`, `nombre`, `apellidos` y `correoInstitucional`). No se instancia directamente: de este actor heredan `Secretario`, `Organizador` y `Alumno` para evitar la duplicidad de casos de uso comunes.

> **Nota:** Los tres perfiles principales son excluyentes entre sí (una misma persona no puede actuar simultáneamente como alumno y como organizador).

| Caso de Uso | Descripción |
| :--- | :--- |
| **Iniciar sesión** | Autentica al usuario con sus credenciales y carga la vista correspondiente a su rol (`Secretario`, `Organizador` o `Alumno`). |
| **Cerrar sesión** | Finaliza la sesión activa y sale de la plataforma. |
| **Consultar perfil** | Visualiza sus datos personales (`dni`, `nombre`, `apellidos`, `correoInstitucional` y, en el caso de alumnos, `numeroCarnet`). No son editables al proceder de los registros de la universidad. |

---

## Actor: `Secretario` *(hereda de `Usuario`)*

Personal de Secretaría o Administración encargado de controlar el catálogo oficial de actividades, asignar los responsables de cada una, cerrar las actas y resolver las solicitudes de reconocimiento de créditos de los alumnos. Es el único perfil autorizado para modificar información una vez cerrada una actividad.

| Caso de Uso | Descripción y Reglas de Negocio |
| :--- | :--- |
| **Gestionar categorías** | Da de alta, modifica o elimina las categorías del reglamento (deportes, debate y participación, cultura…) junto con el tope máximo de créditos validables en cada una. **Regla:** no se puede eliminar una categoría que tenga actividades asociadas. |
| **Crear actividad** | Da de alta una actividad indicando nombre, descripción, departamento, curso académico y categoría. **Regla:** al crearla debe definir al menos un rol de participación. |
| **Gestionar roles de participación** | Añade, modifica o elimina los roles de una actividad (por ejemplo: participante, capitán, orador, voluntario), especificando los créditos asignados y los requisitos que debe cumplir el alumno. **Regla:** no se puede eliminar un rol que ya tenga algún alumno asignado. |
| **Editar o eliminar actividad** | Modifica los datos de una actividad abierta o la elimina si todavía no tiene alumnos con participaciones cerradas. |
| **Asignar organizador** | Selecciona al organizador responsable de una actividad. Solo puede haber un organizador asignado por actividad. |
| **Cambiar organizador** | Sustituye al organizador de una actividad abierta por otro. El organizador anterior pierde el acceso para visualizarla o administrarla. |
| **Cerrar actividad** | Da la actividad por finalizada. A partir de ese momento, el organizador pasa a modo **solo lectura**. |
| **Modificar actividad cerrada** | Permite a Secretaría realizar correcciones excepcionales sobre una actividad que ya ha sido cerrada. |
| **Consultar actividades** | Visualiza cualquier actividad del catálogo, de cualquier curso académico, junto con sus participantes. |
| **Consultar historial de un alumno** | Busca a un alumno por DNI o número de carnet y consulta su historial extracurricular completo con el desglose de créditos. |
| **Consultar solicitudes** | Visualiza el listado de solicitudes presentadas por los alumnos con opciones de filtrado por estado (`pendiente`, `aceptada`, `rechazada`) y por tipo. |
| **Resolver solicitud** | Revisa una solicitud pendiente consultando el historial del alumno y la acepta o la rechaza (indicando el motivo en caso de rechazo). Si se trata de una convalidación de optativa y se acepta, se restan **6 ECTS** del saldo disponible del alumno. |

---

## Actor: `Organizador` *(hereda de `Usuario`)*

Responsable de coordinar una o varias actividades (por ejemplo, la Liga de Debate o el Aula de Teatro). Cada actividad cuenta con un único organizador, encargado de registrar a los alumnos participantes, asignarles su rol y evaluar si han superado los requisitos establecidos.

| Caso de Uso | Descripción y Reglas de Negocio |
| :--- | :--- |
| **Consultar actividades asignadas** | Visualiza las actividades del curso actual que tiene a su cargo e indica si se encuentran abiertas o cerradas (pantalla inicial al acceder). |
| **Consultar participantes** | Muestra el listado de alumnos inscritos en una actividad con su rol, los créditos que les corresponden y su estado (`en curso`, `apto` o `no apto`). Si la actividad está cerrada, opera en modo **solo lectura**. |
| **Añadir miembro a actividad** | Inscribe a un alumno en una actividad abierta asignándole un rol. La participación se registra inicialmente en estado `en curso`. |
| **Asignar rol de participación** | Establece o modifica el rol de un alumno; los créditos se calculan automáticamente según el rol asignado. |
| **Editar o eliminar miembro** | Modifica los datos de un participante o lo da de baja de la actividad mientras esta permanezca abierta. |
| **Validar requisitos de participación** | Al finalizar la actividad, califica a cada alumno como `apto` o `no apto` según el cumplimiento de los requisitos de su rol. Si obtiene `apto`, se habilita la descarga de su diploma. |
| **Exportar miembros a Excel** | Descarga un archivo Excel con el listado de participantes, sus roles, créditos y estados. |
| **Consultar actividades de otros cursos** | Visualiza actividades y listados de participantes de cursos académicos anteriores exclusivamente en modo **solo lectura**. |

---

## Actor: `Alumno` *(hereda de `Usuario`)*

Estudiante de la universidad. No registra sus propias participaciones (función exclusiva del organizador); únicamente consulta su historial, descarga sus diplomas y tramita solicitudes ante Secretaría.

| Caso de Uso | Descripción y Precondiciones |
| :--- | :--- |
| **Consultar historial extracurricular** | Visualiza todas sus actividades (filtrables por curso o por categoría) y el resumen de créditos: acumulados, validables (aplicando el tope máximo de cada categoría), canjeados y disponibles. |
| **Descargar diploma** | Descarga el diploma acreditativo de una actividad. **Precondición:** haber sido calificado como `apto`. |
| **Solicitar acreditación de historial** | Solicita a Secretaría un certificado oficial de todo su historial extracurricular. **Precondición:** tener algún crédito acumulado (`> 0 ECTS`). No descuenta créditos del saldo disponible. |
| **Solicitar convalidación de optativa** | Solicita canjear créditos por una asignatura optativa. **Precondición:** disponer de al menos **6 ECTS validables**. |
| **Consultar estado de solicitudes** | Visualiza las solicitudes realizadas, su estado actual (`pendiente`, `aceptada` o `rechazada`) y el motivo en caso de rechazo. |
| **Descargar certificado de acreditación** | Descarga el certificado oficial una vez que Secretaría ha aceptado su solicitud de acreditación de historial. |

---
## Diagrama de Contexto

|Secretario|Organizador|
|:-:|:-:|
|![Actores y Casos de Uso — Secretario](https://github.com/Silviamontes43/26-27-IdSw1-SDR/blob/main/images/diagramaContextoSecretario.svg)|![Actores y Casos de Uso — Organizador](https://github.com/Silviamontes43/26-27-IdSw1-SDR/blob/main/images/diagramaContextoOrganizador.svg)|
|<div align=right><sup><i>[Código fuente](https://github.com/Silviamontes43/26-27-IdSw1-SDR/blob/main/modelosUML/diagramaContextoSecretario.puml)</i></sup></div>|<div align=right><sup><i>[Código fuente](https://github.com/Silviamontes43/26-27-IdSw1-SDR/blob/main/modelosUML/diagramaContextoOrganizador.puml)</i></sup></div>|

|Alumno|
|:-:|
|![Actores y Casos de Uso — Alumno](https://github.com/Silviamontes43/26-27-IdSw1-SDR/blob/main/images/diagramaContextoAlumno.svg)|
|<div align=right><sup><i>[Código fuente](https://github.com/Silviamontes43/26-27-IdSw1-SDR/blob/main/modelosUML/diagramaContextoAlumno.puml)</i></sup></div>|

</div>
