# 🔍 Especificación de Caso de Uso: `consultarHistorialAlumno()`
---

## 1. Contexto del Estado del Sistema

El **Diagrama de Contexto** muestra el comportamiento de alto nivel del caso de uso `consultarHistorialAlumno()`. El sistema parte de **`SOLICITUDES_GESTION_ABIERTO`** (o **`INICIO_ABIERTO`**) y transiciona a **`HISTORIAL_ALUMNO_ABIERTO`**, permitiendo al secretario auditar el expediente extracurricular completo de cualquier estudiante antes de resolver un trámite.

<div align=center>

|![](https://github.com/Silviamontes43/26-27-IdSw1-SDR/blob/main/images/detallarCasosUso/contextoConsultarHistorialAlumno.svg)<hr>[Código fuente](https://github.com/Silviamontes43/26-27-IdSw1-SDR/blob/main/modelosUML/detallarCasoUso/contextoConsultarHistorialAlumno.puml)|
|:-:|

</div>

---

## 2. Especificación Detallada: `consultarHistorialAlumno()`

A continuación se detalla el contrato funcional y las reglas de auditoría necesarias para que Secretaría consulte el expediente extracurricular de un alumno en la plataforma de **Actividades Extracurriculares (UNEATLÁNTICO)**.

### 📋 Ficha Técnica

| Atributo | Descripción |
| :--- | :--- |
| **Caso de Uso** | `consultarHistorialAlumno()` |
| **Actor Principal** | **Secretario** |
| **Prioridad** | Media (*Should Have*) |
| **Propósito** | Buscar a un estudiante por `dni`, nombre o correo institucional y auditar su expediente extracurricular completo: actividades realizadas, roles, estados de aptitud, créditos brutos, topes aplicados por categoría, créditos canjeados y saldo disponible. |
| **Precondiciones** | • El usuario está autenticado con el perfil exclusivo `Secretario`.<br>• El sistema se encuentra en el estado `SOLICITUDES_GESTION_ABIERTO` o `INICIO_ABIERTO`. |
| **Postcondiciones** | • El sistema muestra la ficha de auditoría extracurricular del alumno seleccionado en modo de consulta.<br>• El sistema transiciona al estado `HISTORIAL_ALUMNO_ABIERTO`. |

---

### 🔄 Flujo de Eventos

La interacción sigue estrictamente el vocabulario de requisitos (sin referencias a componentes de interfaz gráfica ni intenciones internas del actor).

#### ✅ Flujo Principal (*Happy Path*)

| Paso | Interacción Actor — Sistema |
| :---: | :--- |
| **1** | El **secretario** solicita consultar el historial extracurricular de un alumno (directamente desde una solicitud o mediante búsqueda por `dni`/nombre). |
| **2** | El **sistema** localiza el expediente del alumno y recupera todas sus participaciones y solicitudes previas. |
| **3** | El **sistema** calcula el desglose oficial de créditos acumulados, validables (con topes por categoría), canjeados y disponibles. |
| **4** | El **sistema** presenta el expediente detallado del alumno para su verificación. |
| **5** | El caso de uso finaliza y el **sistema** transiciona al estado `HISTORIAL_ALUMNO_ABIERTO`. |

#### ⚠️ Flujos Alternativos y Excepciones

| Código | Punto de desviación | Descripción y resolución del sistema |
| :---: | :--- | :--- |
| **`FA-01`** | **Paso 2** *(Alumno no encontrado en búsqueda)* | Si el criterio de búsqueda introducido no coincide con ningún alumno registrado, el **sistema** muestra un aviso informativo y permite realizar una nueva búsqueda. |

---

## 3. Requisitos No Funcionales

Para garantizar la exactitud en la auditoría administrativa de expedientes, el caso de uso `consultarHistorialAlumno()` está sujeto a los siguientes criterios de calidad:

- **🎯 Trazabilidad completa ($100\%$):** El desglose presentado al secretario debe incluir tanto las actividades cerradas (`apto` / `no apto`) como las que sigan abiertas (`pendiente`) y el historial de convalidaciones previas.
- **⚡ Tiempo de respuesta (< 1 s):** La consulta del expediente debe resolverse en menos de un segundo.

---

## 4. Diagrama de Estados Detallado (`consultarHistorialAlumno()`)

El siguiente diagrama modela la lógica interna completa del caso de uso, diferenciando la localización y carga del expediente del estudiante (**verde**) de las búsquedas sin coincidencias (**rojo**).

<div align=center>

|![](https://github.com/Silviamontes43/26-27-IdSw1-SDR/blob/main/images/detallarCasosUso/diagramaEstadosConsultarHistorialAlumno.svg)<hr>[Código fuente](https://github.com/Silviamontes43/26-27-IdSw1-SDR/blob/main/modelosUML/detallarCasoUso/estadosConsultarHistorialAlumno.puml)|
|:-:|

</div>
