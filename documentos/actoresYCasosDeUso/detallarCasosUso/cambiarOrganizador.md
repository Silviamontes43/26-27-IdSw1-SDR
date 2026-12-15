# 🔄 Especificación de Caso de Uso: `cambiarOrganizador()`
---

## 1. Contexto del Estado del Sistema

El **Diagrama de Contexto** muestra el comportamiento de alto nivel del caso de uso `cambiarOrganizador()`. El sistema parte y retorna al estado estable **`ACTIVIDAD_ABIERTA`**, permitiendo al secretario relevar o añadir responsables de gestión en una actividad abierta.

<div align=center>

|![](https://github.com/Silviamontes43/26-27-IdSw1-SDR/blob/main/images/detallarCasosUso/contextoCambiarOrganizador.svg)<hr>[Código fuente](https://github.com/Silviamontes43/26-27-IdSw1-SDR/blob/main/modelosUML/detallarCasoUso/contextoCambiarOrganizador.puml)|
|:-:|

</div>

---

## 2. Especificación Detallada: `cambiarOrganizador()`

### 📋 Ficha Técnica

| Atributo | Descripción |
| :--- | :--- |
| **Caso de Uso** | `cambiarOrganizador()` |
| **Actor Principal** | **Secretario** |
| **Prioridad** | Media (*Should Have*) |
| **Propósito** | Sustituir al organizador actualmente responsable de una actividad abierta (o desvincularlo en caso de co-gestión) transfiriendo el acceso de gestión a otro usuario con perfil exclusivo `Organizador`. |
| **Precondiciones** | • El usuario está autenticado con el perfil exclusivo `Secretario`.<br>• La actividad se encuentra en estado `abierta` y posee al menos un organizador asignado.<br>• El sistema se encuentra en el estado `ACTIVIDAD_ABIERTA`. |
| **Postcondiciones** | • El nuevo organizador asume la gestión de la actividad y el anterior deja de tener acceso de edición sobre ella (conservando intactos los participantes y evaluaciones previas).<br>• El sistema retorna al estado `ACTIVIDAD_ABIERTA`. |

---

### 🔄 Flujo de Eventos

#### ✅ Flujo Principal (*Happy Path*)

| Paso | Interacción Actor — Sistema |
| :---: | :--- |
| **1** | El **secretario** solicita cambiar el organizador asignado a la actividad abierta. |
| **2** | El **sistema** muestra el organizador actual y el listado de usuarios disponibles con perfil `Organizador`. |
| **3** | El **secretario** selecciona el nuevo organizador responsable y confirma el relevo. |
| **4** | El **sistema** verifica que el nuevo usuario tenga el perfil `Organizador` y sea distinto del actual. |
| **5** | El **sistema** actualiza la asignación transfiriendo los permisos de gestión al nuevo organizador sin alterar las participaciones existentes. |
| **6** | El caso de uso finaliza y el **sistema** retorna al estado `ACTIVIDAD_ABIERTA`. |

#### ⚠️ Flujos Alternativos y Excepciones

| Código | Punto de desviación | Descripción y resolución del sistema |
| :---: | :--- | :--- |
| **`FA-01`** | **Paso 4** *(Selección del mismo organizador actual)* | Si el secretario selecciona al mismo organizador que ya gestiona la actividad, el **sistema** informa de que no hay cambios y regresa al **Paso 2**. |
| **`FA-02`** | **Paso 3** *(Cancelación)* | Si el **secretario** cancela la operación antes de confirmar, el **sistema** mantiene al organizador vigente y retorna a `ACTIVIDAD_ABIERTA`. |

---

## 3. Requisitos No Funcionales

- **🛡️ Continuidad operativa ($100\%$):** El relevo de organizador no debe eliminar ni reiniciar el estado (`pendiente`, `apto`, `no apto`) de los alumnos ya inscritos en la actividad.
- **⚡ Tiempo de respuesta ($< 1\text{ s}$):** El cambio de responsable debe aplicarse en menos de un segundo.

---

## 4. Diagrama de Estados Detallado (`cambiarOrganizador()`)

<div align=center>

|![](https://github.com/Silviamontes43/26-27-IdSw1-SDR/blob/main/images/detallarCasosUso/diagramaEstadosCambiarOrganizador.svg)<hr>[Código fuente](https://github.com/Silviamontes43/26-27-IdSw1-SDR/blob/main/modelosUML/detallarCasoUso/estadosCambiarOrganizador.puml)|
|:-:|

</div>
