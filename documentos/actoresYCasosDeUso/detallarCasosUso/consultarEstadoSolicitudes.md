# 📬 Especificación de Caso de Uso: `consultarEstadoSolicitudes()`
---

## 1. Contexto del Estado del Sistema

El **Diagrama de Contexto** muestra el comportamiento de alto nivel del caso de uso `consultarEstadoSolicitudes()`. El sistema parte de **`INICIO_ABIERTO`** (o **`HISTORIAL_ABIERTO`**) y transiciona a **`SOLICITUDES_ABIERTO`**, permitiendo al alumno hacer seguimiento del estado de sus trámites académicos.

<div align=center>

|![](https://github.com/Silviamontes43/26-27-IdSw1-SDR/blob/main/images/detallarCasosUso/contextoConsultarEstadoSolicitudes.svg)<hr>[Código fuente](https://github.com/Silviamontes43/26-27-IdSw1-SDR/blob/main/modelosUML/detallarCasoUso/contextoConsultarEstadoSolicitudes.puml)|
|:-:|

</div>

---

## 2. Especificación Detallada: `consultarEstadoSolicitudes()`

A continuación se detalla el contrato funcional y las reglas de visualización necesarias para que un alumno consulte el estado de sus solicitudes en la plataforma de **Actividades Extracurriculares (UNEATLÁNTICO)**.

### 📋 Ficha Técnica

| Atributo | Descripción |
| :--- | :--- |
| **Caso de Uso** | `consultarEstadoSolicitudes()` |
| **Actor Principal** | **Alumno** |
| **Prioridad** | Media (*Should Have*) |
| **Propósito** | Visualizar todas las solicitudes presentadas por el alumno (`ACREDITACION_HISTORIAL` y `CONVALIDACION_OPTATIVA`), mostrando su fecha de envío, estado de tramitación (`PENDIENTE`, `ACEPTADA` o `RECHAZADA`) y el motivo o resolución emitida por Secretaría. |
| **Precondiciones** | • El usuario está autenticado con el perfil exclusivo `Alumno`.<br>• El sistema se encuentra en el estado `INICIO_ABIERTO` o `HISTORIAL_ABIERTO`. |
| **Postcondiciones** | • El sistema muestra el listado cronológico de solicitudes del alumno con su estado actual y observaciones.<br>• El sistema transiciona al estado `SOLICITUDES_ABIERTO`. |

---

### 🔄 Flujo de Eventos

La interacción sigue estrictamente el vocabulario de requisitos (sin referencias a componentes de interfaz gráfica ni intenciones internas del actor).

#### ✅ Flujo Principal (*Happy Path*)

| Paso | Interacción Actor — Sistema |
| :---: | :--- |
| **1** | El **alumno** solicita consultar el estado de sus solicitudes académicas. |
| **2** | El **sistema** recupera las solicitudes vinculadas al `dni` del alumno ordenadas de más reciente a más antigua. |
| **3** | El **sistema** presenta cada solicitud indicando su tipo, fecha de creación, estado (`PENDIENTE`, `ACEPTADA`, `RECHAZADA`) y la resolución o comentario de Secretaría. |
| **4** | El caso de uso finaliza y el **sistema** transiciona al estado `SOLICITUDES_ABIERTO`. |

#### ⚠️ Flujos Alternativos y Excepciones

| Código | Punto de desviación | Descripción y resolución del sistema |
| :---: | :--- | :--- |
| **`FA-01`** | **Paso 2** *(Alumno sin solicitudes registradas)* | Si el alumno no ha presentado ninguna solicitud hasta la fecha, el **sistema** muestra un aviso informativo y finaliza en `SOLICITUDES_ABIERTO`. |

---

## 3. Requisitos No Funcionales

Para garantizar la confidencialidad y agilidad en el seguimiento de trámites estudiantiles, el caso de uso `consultarEstadoSolicitudes()` está sujeto a los siguientes criterios de calidad:

- **🔒 Privacidad ($100\%$):** El alumno solo puede consultar sus propias solicitudes asociadas a su sesión autenticada.
- **⚡ Tiempo de respuesta (< 1 s):** La carga del listado de solicitudes debe resolverse en menos de un segundo.

---

## 4. Diagrama de Estados Detallado (`consultarEstadoSolicitudes()`)

El siguiente diagrama modela la lógica interna completa del caso de uso, diferenciando la visualización de solicitudes registradas (**verde**) de la consulta sin trámites previos (**azul**).

<div align=center>

|![](https://github.com/Silviamontes43/26-27-IdSw1-SDR/blob/main/images/detallarCasosUso/diagramaEstadosConsultarEstadoSolicitudes.svg)<hr>[Código fuente](https://github.com/Silviamontes43/26-27-IdSw1-SDR/blob/main/modelosUML/detallarCasoUso/estadosConsultarEstadoSolicitudes.puml)|
|:-:|

</div>
