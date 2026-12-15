# 🏷️ Especificación de Caso de Uso: `asignarRolParticipacion()`
---

## 1. Contexto del Estado del Sistema

El **Diagrama de Contexto** muestra el comportamiento de alto nivel del caso de uso `asignarRolParticipacion()`. El sistema parte y retorna al estado estable **`ACTIVIDAD_ASIGNADA_ABIERTA`**, permitiendo al organizador actualizar el rol desempeñado por un alumno inscrito.

<div align=center>

|![](https://github.com/Silviamontes43/26-27-IdSw1-SDR/blob/main/images/detallarCasosUso/contextoAsignarRolParticipacion.svg)<hr>[Código fuente](https://github.com/Silviamontes43/26-27-IdSw1-SDR/blob/main/modelosUML/detallarCasoUso/contextoAsignarRolParticipacion.puml)|
|:-:|

</div>

---

## 2. Especificación Detallada: `asignarRolParticipacion()`

### 📋 Ficha Técnica

| Atributo | Descripción |
| :--- | :--- |
| **Caso de Uso** | `asignarRolParticipacion()` |
| **Actor Principal** | **Organizador** |
| **Prioridad** | Media (*Should Have*) |
| **Propósito** | Cambiar o asignar el rol de participación de un alumno ya inscrito en una actividad abierta (por ejemplo, promover de *Participante* a *Capitán* o *Ponente*), recalculando automáticamente los créditos `ECTS` asociados a su participación. |
| **Precondiciones** | • El usuario está autenticado con el perfil exclusivo `Organizador`.<br>• La actividad está asignada a dicho organizador y se encuentra en estado `abierta`.<br>• El alumno ya está inscrito en la actividad y existen al menos dos roles definidos.<br>• El sistema se encuentra en el estado `ACTIVIDAD_ASIGNADA_ABIERTA`. |
| **Postcondiciones** | • El nuevo rol queda vinculado a la participación del alumno y los créditos `ECTS` asociados se actualizan automáticamente conforme al nuevo rol.<br>• El sistema retorna al estado `ACTIVIDAD_ASIGNADA_ABIERTA`. |

---

### 🔄 Flujo de Eventos

#### ✅ Flujo Principal (*Happy Path*)

| Paso | Interacción Actor — Sistema |
| :---: | :--- |
| **1** | El **organizador** selecciona un alumno inscrito en su actividad abierta y solicita cambiar su rol de participación. |
| **2** | El **sistema** muestra los roles definidos para la actividad junto con los créditos `ECTS` y requisitos de cada uno. |
| **3** | El **organizador** selecciona el nuevo rol y confirma el cambio. |
| **4** | El **sistema** verifica que la actividad siga `abierta`, actualiza el rol del alumno y recalcula automáticamente los créditos asociados a su participación. |
| **5** | El caso de uso finaliza y el **sistema** retorna al estado `ACTIVIDAD_ASIGNADA_ABIERTA`. |

#### ⚠️ Flujos Alternativos y Excepciones

| Código | Punto de desviación | Descripción y resolución del sistema |
| :---: | :--- | :--- |
| **`FA-01`** | **Paso 1 o 4** *(Actividad en estado cerrada)* | **Regla de negocio:** si la actividad ya ha sido cerrada por Secretaría, el **sistema** bloquea el cambio de rol y mantiene el estado de consulta. |
| **`FA-02`** | **Paso 3** *(Cancelación)* | Si el **organizador** cancela la operación antes de confirmar, el **sistema** mantiene el rol original y retorna a `ACTIVIDAD_ASIGNADA_ABIERTA`. |

---

## 3. Requisitos No Funcionales

- **📐 Recálculo automático ($100\%$):** El cambio de rol debe actualizar de forma inmediata los créditos `ECTS` vinculados a la participación sin intervención manual.
- **⚡ Tiempo de respuesta ($< 1\text{ s}$):** La asignación del nuevo rol debe completarse en menos de un segundo.

---

## 4. Diagrama de Estados Detallado (`asignarRolParticipacion()`)

<div align=center>

|![](https://github.com/Silviamontes43/26-27-IdSw1-SDR/blob/main/images/detallarCasosUso/diagramaEstadosAsignarRolParticipacion.svg)<hr>[Código fuente](https://github.com/Silviamontes43/26-27-IdSw1-SDR/blob/main/modelosUML/detallarCasoUso/estadosAsignarRolParticipacion.puml)|
|:-:|

</div>
