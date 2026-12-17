# Especificación de Caso de Uso: `eliminarActividad()`
---

## 1. Contexto del Estado del Sistema

El **Diagrama de Contexto** muestra el comportamiento de alto nivel del caso de uso `eliminarActividad()`. El sistema parte del estado **`ACTIVIDAD_ABIERTA`** y transiciona a **`ACTIVIDADES_ABIERTO`** si la actividad es eliminada del catálogo, o retorna a **`ACTIVIDAD_ABIERTA`** si la operación se bloquea o se cancela.

<div align=center>

|![](https://github.com/Silviamontes43/26-27-IdSw1-SDR/blob/main/images/detallarCasosUso/contextoEliminarActividad.svg)<hr>[Código fuente](https://github.com/Silviamontes43/26-27-IdSw1-SDR/blob/main/modelosUML/detallarCasoUso/contextoEliminarActividad.puml)|
|:-:|

</div>

---

## 2. Especificación Detallada: `eliminarActividad()`

### Ficha Técnica

| Atributo | Descripción |
| :--- | :--- |
| **Caso de Uso** | `eliminarActividad()` |
| **Actor Principal** | **Secretario** |
| **Prioridad** | Media (*Should Have*) |
| **Propósito** | Eliminar permanentemente del catálogo una actividad extracurricular en estado `abierta`, únicamente cuando no posea ningún alumno inscrito. |
| **Precondiciones** | • El usuario está autenticado con el perfil exclusivo `Secretario`.<br>• La actividad seleccionada existe y se encuentra en estado `abierta`.<br>• El sistema se encuentra en el estado `ACTIVIDAD_ABIERTA`. |
| **Postcondiciones** | • **Si se confirma (0 participantes):** la actividad y sus roles asociados se eliminan del catálogo y el sistema transiciona a `ACTIVIDADES_ABIERTO`.<br>• **Si se bloquea o cancela:** la actividad permanece intacta y el sistema retorna a `ACTIVIDAD_ABIERTA`. |

---

### Flujo de Eventos

#### Flujo Principal (*Happy Path*)

| Paso | Interacción Actor — Sistema |
| :---: | :--- |
| **1** | El **secretario** solicita eliminar la actividad extracurricular abierta. |
| **2** | El **sistema** comprueba que la actividad tenga 0 participaciones registradas. |
| **3** | El **sistema** solicita confirmación definitiva de borrado. |
| **4** | El **secretario** confirma la eliminación. |
| **5** | El **sistema** elimina la actividad y sus roles asociados del catálogo, y transiciona a `ACTIVIDADES_ABIERTO`. |

#### Flujos Alternativos y Excepciones

| Código | Punto de desviación | Descripción y resolución del sistema |
| :---: | :--- | :--- |
| **`FA-01`** | **Paso 2** *(Actividad con alumnos inscritos)* | **Regla de negocio:** si la actividad tiene al menos un alumno inscrito, el **sistema** bloquea la eliminación para preservar la integridad académica, informa del motivo y retorna a `ACTIVIDAD_ABIERTA`. |
| **`FA-02`** | **Paso 4** *(Cancelación)* | Si el **secretario** cancela la confirmación de borrado, el **sistema** conserva la actividad en el catálogo y retorna a `ACTIVIDAD_ABIERTA`. |

---

## 3. Requisitos No Funcionales

- **Integridad referencial ($100\%$):** Queda prohibido eliminar cualquier actividad que posea registros de participación asociados.
- **Tiempo de respuesta (menor de 1 s):** La comprobación de participantes y la eliminación deben completarse en menos de un segundo.

---

## 4. Diagrama de Estados Detallado (`eliminarActividad()`)

<div align=center>

|![](https://github.com/Silviamontes43/26-27-IdSw1-SDR/blob/main/images/detallarCasosUso/estadosEliminarActividad.svg)<hr>[Código fuente](https://github.com/Silviamontes43/26-27-IdSw1-SDR/blob/main/modelosUML/detallarCasoUso/estadosEliminarActividad.puml)|
|:-:|

</div>
