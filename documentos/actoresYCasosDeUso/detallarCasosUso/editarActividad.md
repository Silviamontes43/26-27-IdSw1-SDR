# Especificación de Caso de Uso: `editarActividad()`
---

## 1. Contexto del Estado del Sistema

El **Diagrama de Contexto** muestra el comportamiento de alto nivel del caso de uso `editarActividad()`. El sistema parte y retorna al estado estable **`ACTIVIDAD_ABIERTA`**, permitiendo al secretario actualizar los datos descriptivos de una actividad extracurricular antes de su cierre oficial.

<div align=center>

|![](https://github.com/Silviamontes43/26-27-IdSw1-SDR/blob/main/images/detallarCasosUso/contextoEditarActividad.svg)<hr>[Código fuente](https://github.com/Silviamontes43/26-27-IdSw1-SDR/blob/main/modelosUML/detallarCasoUso/contextoEditarActividad.puml)|
|:-:|

</div>

---

## 2. Especificación Detallada: `editarActividad()`

### Ficha Técnica

| Atributo | Descripción |
| :--- | :--- |
| **Caso de Uso** | `editarActividad()` |
| **Actor Principal** | **Secretario** |
| **Prioridad** | Media (*Should Have*) |
| **Propósito** | Modificar los datos descriptivos de una actividad extracurricular que aún se encuentra en estado `abierta` (nombre, descripción, departamento, curso académico y categoría). |
| **Precondiciones** | • El usuario está autenticado con el perfil exclusivo `Secretario`.<br>• La actividad seleccionada existe y se encuentra en estado `abierta`.<br>• El sistema se encuentra en el estado `ACTIVIDAD_ABIERTA`. |
| **Postcondiciones** | • Los datos generales de la actividad quedan actualizados en el catálogo sin alterar las participaciones ya registradas.<br>• El sistema retorna al estado `ACTIVIDAD_ABIERTA`. |

---

### Flujo de Eventos

#### Flujo Principal (*Happy Path*)

| Paso | Interacción Actor — Sistema |
| :---: | :--- |
| **1** | El **secretario** selecciona la opción de editar la actividad extracurricular abierta. |
| **2** | El **sistema** presenta los datos actuales de la actividad (nombre, descripción, departamento, curso académico y categoría). |
| **3** | El **secretario** modifica los campos deseados y confirma los cambios. |
| **4** | El **sistema** valida que todos los campos obligatorios sigan completos y guarda las modificaciones. |
| **5** | El caso de uso finaliza y el **sistema** retorna al estado `ACTIVIDAD_ABIERTA`. |

#### Flujos Alternativos y Excepciones

| Código | Punto de desviación | Descripción y resolución del sistema |
| :---: | :--- | :--- |
| **`FA-01`** | **Paso 4** *(Campos obligatorios vacíos)* | Si el secretario deja en blanco algún campo obligatorio durante la edición, el **sistema** muestra un error de validación y regresa al **Paso 2**. |
| **`FA-02`** | **Paso 3** *(Cancelación)* | Si el **secretario** cancela la edición antes de confirmar, el **sistema** descarta los cambios y retorna a `ACTIVIDAD_ABIERTA`. |

---

## 3. Requisitos No Funcionales

- **Integridad de datos ($100\%$):** La edición de datos descriptivos no debe modificar los participantes inscritos ni sus evaluaciones actuales.
- **Tiempo de respuesta (menor de 1 s):** La validación y guardado de cambios deben completarse en menos de un segundo.

---

## 4. Diagrama de Estados Detallado (`editarActividad()`)

<div align=center>

|![](https://github.com/Silviamontes43/26-27-IdSw1-SDR/blob/main/images/detallarCasosUso/estadosEditarActividad.svg)<hr>[Código fuente](https://github.com/Silviamontes43/26-27-IdSw1-SDR/blob/main/modelosUML/detallarCasoUso/estadosEditarActividad.puml)|
|:-:|

</div>
