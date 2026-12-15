# 🗂️ Especificación de Caso de Uso: `consultarSolicitudes()`
---

## 1. Contexto del Estado del Sistema

El **Diagrama de Contexto** muestra el comportamiento de alto nivel del caso de uso `consultarSolicitudes()`. El sistema parte del estado **`INICIO_ABIERTO`** del secretario y transiciona a **`SOLICITUDES_GESTION_ABIERTO`**, permitiendo revisar y filtrar la bandeja de trámites académicos pendientes o resueltos.

<div align=center>

|![](https://github.com/Silviamontes43/26-27-IdSw1-SDR/blob/main/images/detallarCasosUso/contextoConsultarSolicitudes.svg)<hr>[Código fuente](https://github.com/Silviamontes43/26-27-IdSw1-SDR/blob/main/modelosUML/detallarCasoUso/contextoConsultarSolicitudes.puml)|
|:-:|

</div>

---

## 2. Especificación Detallada: `consultarSolicitudes()`

A continuación se detalla el contrato funcional y las condiciones operativas necesarias para que Secretaría consulte la bandeja de solicitudes en la plataforma de **Actividades Extracurriculares (UNEATLÁNTICO)**.

### 📋 Ficha Técnica

| Atributo | Descripción |
| :--- | :--- |
| **Caso de Uso** | `consultarSolicitudes()` |
| **Actor Principal** | **Secretario** |
| **Prioridad** | Media (*Should Have*) |
| **Propósito** | Visualizar la bandeja general de solicitudes presentadas por los estudiantes (`ACREDITACION_HISTORIAL` y `CONVALIDACION_OPTATIVA`), pudiendo filtrar por estado (`PENDIENTE`, `ACEPTADA`, `RECHAZADA`), tipo o alumno. |
| **Precondiciones** | • El usuario está autenticado con el perfil exclusivo `Secretario`.<br>• El sistema se encuentra en el estado `INICIO_ABIERTO` (o `SOLICITUDES_GESTION_ABIERTO`). |
| **Postcondiciones** | • El sistema muestra la relación de solicitudes que cumplen los filtros aplicados, priorizando las pendientes de resolución.<br>• El sistema transiciona al estado `SOLICITUDES_GESTION_ABIERTO`. |

---

### 🔄 Flujo de Eventos

La interacción sigue estrictamente el vocabulario de requisitos (sin referencias a componentes de interfaz gráfica ni intenciones internas del actor).

#### ✅ Flujo Principal (*Happy Path*)

| Paso | Interacción Actor — Sistema |
| :---: | :--- |
| **1** | El **secretario** solicita consultar la bandeja de solicitudes académicas. |
| **2** | El **sistema** recupera las solicitudes registradas mostrando por defecto las que se encuentran en estado `PENDIENTE`. |
| **3** | El **secretario** aplica opcionalmente filtros por estado, tipo de trámite o datos del alumno. |
| **4** | El **sistema** actualiza la lista con las solicitudes coincidentes mostrando alumno, tipo, fecha y estado. |
| **5** | El caso de uso finaliza y el **sistema** transiciona al estado `SOLICITUDES_GESTION_ABIERTO`. |

#### ⚠️ Flujos Alternativos y Excepciones

| Código | Punto de desviación | Descripción y resolución del sistema |
| :---: | :--- | :--- |
| **`FA-01`** | **Paso 2 o 4** *(Sin solicitudes pendientes o sin coincidencias)* | Si no existen solicitudes que cumplan el criterio seleccionado, el **sistema** informa de que no hay solicitudes en la bandeja y mantiene el estado `SOLICITUDES_GESTION_ABIERTO`. |

---

## 3. Requisitos No Funcionales

Para garantizar una gestión administrativa ágil sobre los trámites recibidos, el caso de uso `consultarSolicitudes()` está sujeto a los siguientes criterios de calidad:

- **⚡ Tiempo de respuesta (< 1 s):** La carga y filtrado de la bandeja de solicitudes debe resolverse en menos de un segundo.
- **🎯 Ordenación operativa:** Las solicitudes en estado `PENDIENTE` deben presentarse ordenadas por antigüedad para evitar retrasos administrativos.

---

## 4. Diagrama de Estados Detallado (`consultarSolicitudes()`)

El siguiente diagrama modela la lógica interna completa del caso de uso, diferenciando la carga de solicitudes registradas (**verde**) de la bandeja vacía (**azul**).

<div align=center>

|![](https://github.com/Silviamontes43/26-27-IdSw1-SDR/blob/main/images/detallarCasosUso/diagramaEstadosConsultarSolicitudes.svg)<hr>[Código fuente](https://github.com/Silviamontes43/26-27-IdSw1-SDR/blob/main/modelosUML/detallarCasoUso/estadosConsultarSolicitudes.puml)|
|:-:|

</div>
