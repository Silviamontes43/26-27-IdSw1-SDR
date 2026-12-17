# Especificación de Caso de Uso: `eliminarMiembro()`
---

## 1. Contexto del Estado del Sistema

El **Diagrama de Contexto** muestra el comportamiento de alto nivel del caso de uso `eliminarMiembro()`. El sistema parte y retorna al estado estable **`ACTIVIDAD_ASIGNADA_ABIERTA`**, permitiendo al organizador dar de baja definitivamente a un participante inscrito mientras la actividad siga abierta.

<div align=center>

|![](https://github.com/Silviamontes43/26-27-IdSw1-SDR/blob/main/images/detallarCasosUso/contextoEliminarMiembro.svg)<hr>[Código fuente](https://github.com/Silviamontes43/26-27-IdSw1-SDR/blob/main/modelosUML/detallarCasoUso/contextoEliminarMiembro.puml)|
|:-:|

</div>

---

## 2. Especificación Detallada: `eliminarMiembro()`

### Ficha Técnica

| Atributo | Descripción |
| :--- | :--- |
| **Caso de Uso** | `eliminarMiembro()` |
| **Actor Principal** | **Organizador** |
| **Prioridad** | Media (*Should Have*) |
| **Propósito** | Dar de baja y eliminar permanentemente el registro de participación de un alumno en una actividad abierta (por ejemplo, ante una inscripción errónea o renuncia temprana). |
| **Precondiciones** | • El usuario está autenticado con el perfil exclusivo `Organizador`.<br>• La actividad está asignada a dicho organizador y se encuentra en estado `abierta`.<br>• El alumno figura inscrito en la actividad.<br>• El sistema se encuentra en el estado `ACTIVIDAD_ASIGNADA_ABIERTA`. |
| **Postcondiciones** | • **Si se confirma:** el registro de participación del alumno se elimina definitivamente de la actividad y se actualiza el listado de inscritos.<br>• **Si se bloquea o cancela:** la inscripción del alumno se conserva sin cambios.<br>• El sistema retorna al estado `ACTIVIDAD_ASIGNADA_ABIERTA`. |

---

### Flujo de Eventos

#### Flujo Principal (*Happy Path*)

| Paso | Interacción Actor — Sistema |
| :---: | :--- |
| **1** | El **organizador** selecciona un alumno inscrito en su actividad abierta y solicita eliminarlo de la actividad. |
| **2** | El **sistema** verifica que la actividad continúe en estado `abierta` y solicita confirmación definitiva de baja. |
| **3** | El **organizador** confirma la eliminación. |
| **4** | El **sistema** borra el registro de participación del alumno y refresca el listado de inscritos. |
| **5** | El caso de uso finaliza y el **sistema** retorna al estado `ACTIVIDAD_ASIGNADA_ABIERTA`. |

#### Flujos Alternativos y Excepciones

| Código | Punto de desviación | Descripción y resolución del sistema |
| :---: | :--- | :--- |
| **`FA-01`** | **Paso 2** *(Actividad en estado cerrada)* | **Regla de negocio:** si Secretaría ya ha cerrado la actividad, el **sistema** bloquea la baja del participante y mantiene el estado de consulta. |
| **`FA-02`** | **Paso 3** *(Cancelación)* | Si el **organizador** cancela la confirmación de baja, el **sistema** mantiene inscrito al alumno y retorna a `ACTIVIDAD_ASIGNADA_ABIERTA`. |

---

## 3. Requisitos No Funcionales

- **Bloqueo tras cierre ($100\%$):** Ningún organizador puede eliminar participantes una vez cerrada la actividad.
- **Tiempo de respuesta (menor de 1 s):** La eliminación de la participación debe completarse en menos de un segundo.

---

## 4. Diagrama de Estados Detallado (`eliminarMiembro()`)

<div align=center>

|![](https://github.com/Silviamontes43/26-27-IdSw1-SDR/blob/main/images/detallarCasosUso/diagramaEstadosEliminarMiembro.svg)<hr>[Código fuente](https://github.com/Silviamontes43/26-27-IdSw1-SDR/blob/main/modelosUML/detallarCasoUso/estadosEliminarMiembro.puml)|
|:-:|

</div>
