# ✏️ Especificación de Caso de Uso: `editarOEliminarActividad()`
---

## 1. Contexto del Estado del Sistema

El **Diagrama de Contexto** muestra el comportamiento de alto nivel del caso de uso `editarOEliminarActividad()`. El sistema parte del estado **`ACTIVIDAD_ABIERTA`** y retorna a **`ACTIVIDAD_ABIERTA`** tras una edición o a **`ACTIVIDADES_ABIERTO`** si la actividad es eliminada del catálogo.

<div align=center>

|![](https://github.com/Silviamontes43/26-27-IdSw1-SDR/blob/main/images/detallarCasosUso/contextoEditarOEliminarActividad.svg)<hr>[Código fuente](https://github.com/Silviamontes43/26-27-IdSw1-SDR/blob/main/modelosUML/detallarCasoUso/contextoEditarOEliminarActividad.puml)|
|:-:|

</div>

---

## 2. Especificación Detallada: `editarOEliminarActividad()`

### 📋 Ficha Técnica

| Atributo | Descripción |
| :--- | :--- |
| **Caso de Uso** | `editarOEliminarActividad()` |
| **Actor Principal** | **Secretario** |
| **Prioridad** | Media (*Should Have*) |
| **Propósito** | Modificar los datos descriptivos de una actividad extracurricular que aún se encuentra en estado `abierta` o eliminarla permanentemente del catálogo siempre que no tenga alumnos inscritos. |
| **Precondiciones** | • El usuario está autenticado con el perfil exclusivo `Secretario`.<br>• La actividad seleccionada existe y se encuentra en estado `abierta`.<br>• El sistema se encuentra en el estado `ACTIVIDAD_ABIERTA`. |
| **Postcondiciones** | • **En edición:** los datos generales de la actividad quedan actualizados en el catálogo y el sistema retorna a `ACTIVIDAD_ABIERTA`.<br>• **En eliminación:** la actividad y sus roles se eliminan del catálogo y el sistema transiciona a `ACTIVIDADES_ABIERTO`. |

---

### 🔄 Flujo de Eventos

#### ✅ Flujo Principal (*Happy Path* — Editar Actividad)

| Paso | Interacción Actor — Sistema |
| :---: | :--- |
| **1** | El **secretario** selecciona la opción de editar la actividad extracurricular abierta. |
| **2** | El **sistema** presenta los datos actuales de la actividad (nombre, descripción, departamento, curso académico y categoría). |
| **3** | El **secretario** modifica los campos deseados y confirma los cambios. |
| **4** | El **sistema** valida que todos los campos obligatorios sigan completos y guarda las modificaciones. |
| **5** | El caso de uso finaliza y el **sistema** retorna al estado `ACTIVIDAD_ABIERTA`. |

#### ⚠️ Flujos Alternativos y Excepciones

| Código | Punto de desviación | Descripción y resolución del sistema |
| :---: | :--- | :--- |
| **`FA-01`** | **Paso 1** *(Eliminar actividad sin participantes)* | El **secretario** solicita eliminar la actividad; el **sistema** verifica que tenga $0$ participaciones registradas, solicita confirmación definitiva y elimina la actividad transicionando a `ACTIVIDADES_ABIERTO`. |
| **`FA-02`** | **FA-01** *(Actividad con alumnos inscritos)* | **Regla de negocio:** si la actividad tiene al menos un alumno inscrito, el **sistema** bloquea la eliminación para preservar la integridad académica, informa del motivo y retorna a `ACTIVIDAD_ABIERTA`. |
| **`FA-03`** | **Paso 4** *(Campos obligatorios vacíos)* | Si el secretario deja en blanco algún campo obligatorio durante la edición, el **sistema** muestra un error de validación y regresa al **Paso 2**. |
| **`FA-04`** | **Paso 3 o FA-01** *(Cancelación)* | Si el **secretario** cancela la edición o la confirmación de borrado, el **sistema** descarta los cambios y retorna a `ACTIVIDAD_ABIERTA`. |

---

## 3. Requisitos No Funcionales

- **🛡️ Integridad referencial ($100\%$):** Queda prohibido eliminar cualquier actividad que posea registros de participación asociados.
- **⚡ Tiempo de respuesta ($< 1\text{ s}$):** La actualización o comprobación de borrado debe completarse en menos de un segundo.

---

## 4. Diagrama de Estados Detallado (`editarOEliminarActividad()`)

<div align=center>

|![](https://github.com/Silviamontes43/26-27-IdSw1-SDR/blob/main/images/detallarCasosUso/diagramaEstadosEditarOEliminarActividad.svg)<hr>[Código fuente](https://github.com/Silviamontes43/26-27-IdSw1-SDR/blob/main/modelosUML/detallarCasoUso/estadosEditarOEliminarActividad.puml)|
|:-:|

</div>
