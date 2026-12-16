# 🧑‍🔧 Especificación de Caso de Uso: `editarOEliminarMiembro()`
---

## 1. Contexto del Estado del Sistema

El **Diagrama de Contexto** muestra el comportamiento de alto nivel del caso de uso `editarOEliminarMiembro()`. El sistema parte y retorna al estado estable **`ACTIVIDAD_ASIGNADA_ABIERTA`**, permitiendo al organizador corregir datos de inscripción o dar de baja a un participante en una actividad abierta.

<div align=center>

|![](https://github.com/Silviamontes43/26-27-IdSw1-SDR/blob/main/images/detallarCasosUso/contextoEditarOEliminarMiembro.svg)<hr>[Código fuente](https://github.com/Silviamontes43/26-27-IdSw1-SDR/blob/main/modelosUML/detallarCasoUso/contextoEditarOEliminarMiembro.puml)|
|:-:|

</div>

---

## 2. Especificación Detallada: `editarOEliminarMiembro()`

A continuación se detalla el contrato funcional y las restricciones operativas necesarias para editar o dar de baja participaciones de alumnos en la plataforma de **Actividades Extracurriculares (UNEATLÁNTICO)**.

### 📋 Ficha Técnica

| Atributo | Descripción |
| :--- | :--- |
| **Caso de Uso** | `editarOEliminarMiembro()` |
| **Actor Principal** | **Organizador** |
| **Prioridad** | Media (*Should Have*) |
| **Propósito** | Modificar los datos operativos de la inscripción de un alumno (como observaciones o rol asignado) o eliminar su participación de una actividad abierta (por ejemplo, ante una inscripción errónea o renuncia temprana). |
| **Precondiciones** | • El usuario está autenticado con el perfil exclusivo `Organizador`.<br>• La actividad está asignada a dicho organizador y se encuentra en estado `abierta`.<br>• El alumno figura inscrito en la actividad.<br>• El sistema se encuentra en el estado `ACTIVIDAD_ASIGNADA_ABIERTA`. |
| **Postcondiciones** | • **En edición:** la participación del alumno queda actualizada.<br>• **En baja:** el registro de participación del alumno desaparece de la actividad.<br>• El sistema retorna al estado `ACTIVIDAD_ASIGNADA_ABIERTA`. |

---

### 🔄 Flujo de Eventos

La interacción sigue estrictamente el vocabulario de requisitos (sin referencias a componentes de interfaz gráfica ni intenciones internas del actor).

#### ✅ Flujo Principal (*Happy Path* — Dar de Baja / Eliminar Miembro)

| Paso | Interacción Actor — Sistema |
| :---: | :--- |
| **1** | El **organizador** selecciona un alumno inscrito y solicita editar su inscripción o eliminarlo de la actividad. |
| **2** | El **sistema** verifica que la actividad continúe en estado `abierta` y solicita confirmación de baja (o presenta los datos editables de la participación). |
| **3** | El **organizador** confirma la eliminación (o guarda los cambios editados). |
| **4** | El **sistema** elimina el registro de participación (o actualiza los datos) y refresca el listado de inscritos. |
| **5** | El caso de uso finaliza y el **sistema** retorna al estado `ACTIVIDAD_ASIGNADA_ABIERTA`. |

#### ⚠️ Flujos Alternativos y Excepciones

| Código | Punto de desviación | Descripción y resolución del sistema |
| :---: | :--- | :--- |
| **`FA-01`** | **Paso 2** *(Actividad en estado cerrada)* | **Regla de negocio:** si Secretaría ya ha cerrado la actividad, el **sistema** impide dar de baja o editar participantes y mantiene el estado de consulta. |
| **`FA-02`** | **Paso 3** *(Cancelación)* | Si el **organizador** cancela la acción antes de confirmar, el **sistema** conserva sin cambios la inscripción del alumno y retorna a `ACTIVIDAD_ASIGNADA_ABIERTA`. |

---

## 3. Requisitos No Funcionales

Para garantizar el respeto al cierre oficial de actas por Secretaría, el caso de uso `editarOEliminarMiembro()` está sujeto a los siguientes criterios de calidad:

- **🛡️ Bloqueo tras cierre ($100\%$):** Ningún organizador puede eliminar ni editar participantes una vez cerrada la actividad.
- **⚡ Tiempo de respuesta (menor de 1 s):** La baja o actualización de la participación debe completarse en menos de un segundo.

---

## 4. Diagrama de Estados Detallado (`editarOEliminarMiembro()`)

El siguiente diagrama modela la lógica interna completa del caso de uso, diferenciando la actualización o baja confirmada (**verde**), la cancelación del organizador (**azul**) y el bloqueo por actividad cerrada (**rojo**).

<div align=center>

|![](https://github.com/Silviamontes43/26-27-IdSw1-SDR/blob/main/images/detallarCasosUso/diagramaEstadosEditarOEliminarMiembro.svg)<hr>[Código fuente](https://github.com/Silviamontes43/26-27-IdSw1-SDR/blob/main/modelosUML/detallarCasoUso/estadosEditarOEliminarMiembro.puml)|
|:-:|

</div>
