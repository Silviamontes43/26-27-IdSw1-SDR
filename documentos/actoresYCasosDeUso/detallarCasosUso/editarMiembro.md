# Especificación de Caso de Uso: `editarMiembro()`
---

## 1. Contexto del Estado del Sistema

El **Diagrama de Contexto** muestra el comportamiento de alto nivel del caso de uso `editarMiembro()`. El sistema parte y retorna al estado estable **`ACTIVIDAD_ASIGNADA_ABIERTA`**, permitiendo al organizador actualizar los datos operativos de la inscripción de un participante mientras la actividad permanece abierta.

<div align=center>

|![](https://github.com/Silviamontes43/26-27-IdSw1-SDR/blob/main/images/detallarCasosUso/contextoEditarMiembro.svg)<hr>[Código fuente](https://github.com/Silviamontes43/26-27-IdSw1-SDR/blob/main/modelosUML/detallarCasoUso/contextoEditarMiembro.puml)|
|:-:|

</div>

---

## 2. Especificación Detallada: `editarMiembro()`

### Ficha Técnica

| Atributo | Descripción |
| :--- | :--- |
| **Caso de Uso** | `editarMiembro()` |
| **Actor Principal** | **Organizador** |
| **Prioridad** | Media (*Should Have*) |
| **Propósito** | Modificar los datos operativos de la inscripción de un alumno ya registrado en una actividad abierta (como observaciones o ajustes vinculados a su participación), manteniendo activa su inscripción. |
| **Precondiciones** | • El usuario está autenticado con el perfil exclusivo `Organizador`.<br>• La actividad está asignada a dicho organizador y se encuentra en estado `abierta`.<br>• El alumno figura inscrito en la actividad.<br>• El sistema se encuentra en el estado `ACTIVIDAD_ASIGNADA_ABIERTA`. |
| **Postcondiciones** | • Los datos de la participación del alumno quedan actualizados sin darlo de baja de la actividad.<br>• El sistema retorna al estado `ACTIVIDAD_ASIGNADA_ABIERTA`. |

---

### Flujo de Eventos

#### Flujo Principal (*Happy Path*)

| Paso | Interacción Actor — Sistema |
| :---: | :--- |
| **1** | El **organizador** selecciona un alumno inscrito en su actividad abierta y solicita editar los datos de su participación. |
| **2** | El **sistema** verifica que la actividad continúe en estado `abierta` y presenta los datos editables del registro de participación. |
| **3** | El **organizador** realiza las modificaciones necesarias y confirma los cambios. |
| **4** | El **sistema** valida y guarda los nuevos datos actualizando el listado de participantes. |
| **5** | El caso de uso finaliza y el **sistema** retorna al estado `ACTIVIDAD_ASIGNADA_ABIERTA`. |

#### Flujos Alternativos y Excepciones

| Código | Punto de desviación | Descripción y resolución del sistema |
| :---: | :--- | :--- |
| **`FA-01`** | **Paso 2** *(Actividad en estado cerrada)* | **Regla de negocio:** si Secretaría ya ha cerrado la actividad, el **sistema** bloquea la edición del participante y mantiene el estado de consulta. |
| **`FA-02`** | **Paso 3** *(Cancelación)* | Si el **organizador** cancela la edición antes de confirmar, el **sistema** conserva los datos anteriores y retorna a `ACTIVIDAD_ASIGNADA_ABIERTA`. |

---

## 3. Requisitos No Funcionales

- **Bloqueo tras cierre ($100\%$):** Ningún organizador puede modificar datos de participantes una vez cerrada la actividad.
- **Tiempo de respuesta (menor de 1 s):** La actualización del registro debe completarse en menos de un segundo.

---

## 4. Diagrama de Estados Detallado (`editarMiembro()`)

<div align=center>

|![](https://github.com/Silviamontes43/26-27-IdSw1-SDR/blob/main/images/detallarCasosUso/estadosEditarMiembro.svg)<hr>[Código fuente](https://github.com/Silviamontes43/26-27-IdSw1-SDR/blob/main/modelosUML/detallarCasoUso/estadosEditarMiembro.puml)|
|:-:|

</div>
