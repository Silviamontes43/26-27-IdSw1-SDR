# 🧑‍🎓 Especificación de Caso de Uso: `anadirMiembroActividad()`
---

## 1. Contexto del Estado del Sistema

El **Diagrama de Contexto** muestra el comportamiento de alto nivel del caso de uso `anadirMiembroActividad()`. El sistema parte y retorna al estado estable **`ACTIVIDAD_ASIGNADA_ABIERTA`**, permitiendo al organizador inscribir alumnos en una actividad que se encuentre abierta.

<div align=center>

|![](https://github.com/Silviamontes43/26-27-IdSw1-SDR/blob/main/images/detallarCasosUso/contextoAnadirMiembroActividad.svg)<hr>[Código fuente](https://github.com/Silviamontes43/26-27-IdSw1-SDR/blob/main/modelosUML/detallarCasoUso/contextoAnadirMiembroActividad.puml)|
|:-:|

</div>

---

## 2. Especificación Detallada: `anadirMiembroActividad()`

A continuación se detalla el contrato funcional y las reglas de negocio necesarias para incorporar un estudiante como participante de una actividad extracurricular en la plataforma de **Actividades Extracurriculares (UNEATLÁNTICO)**.

### 📋 Ficha Técnica

| Atributo | Descripción |
| :--- | :--- |
| **Caso de Uso** | `anadirMiembroActividad()` |
| **Actor Principal** | **Organizador** |
| **Prioridad** | Alta (*Must Have*) |
| **Propósito** | Inscribir a un alumno matriculado en una actividad extracurricular abierta asignada al organizador, vinculándolo a un rol de participación específico y dejando su calificación inicial en estado `pendiente`. |
| **Precondiciones** | • El usuario está autenticado con el perfil exclusivo `Organizador`.<br>• La actividad está asignada a dicho organizador y se encuentra en estado `abierta`.<br>• El alumno existe en el directorio institucional con perfil `Alumno`.<br>• El sistema se encuentra en el estado `ACTIVIDAD_ASIGNADA_ABIERTA`. |
| **Postcondiciones** | • Se crea un registro de participación vinculando al alumno con la actividad y el rol seleccionado.<br>• La participación queda inicializada con estado de evaluación `pendiente`.<br>• El sistema retorna al estado `ACTIVIDAD_ASIGNADA_ABIERTA`. |

---

### 🔄 Flujo de Eventos

La interacción sigue estrictamente el vocabulario de requisitos (sin referencias a componentes de interfaz gráfica ni intenciones internas del actor).

#### ✅ Flujo Principal (*Happy Path*)

| Paso | Interacción Actor — Sistema |
| :---: | :--- |
| **1** | El **organizador** solicita añadir un miembro a la actividad abierta. |
| **2** | El **organizador** busca e identifica al alumno mediante su DNI, nombre o correo institucional y selecciona uno de los roles definidos en la actividad. |
| **3** | El **sistema** valida que el alumno exista en la base de datos institucional, posea el perfil `Alumno` y no esté ya inscrito en la misma actividad. |
| **4** | El **sistema** registra la participación del alumno con el rol seleccionado y estado de aptitud `pendiente`. |
| **5** | El caso de uso finaliza y el **sistema** retorna al estado `ACTIVIDAD_ASIGNADA_ABIERTA`. |

#### ⚠️ Flujos Alternativos y Excepciones

| Código | Punto de desviación | Descripción y resolución del sistema |
| :---: | :--- | :--- |
| **`FA-01`** | **Paso 3** *(Alumno ya inscrito en la actividad)* | **Regla de negocio:** si el alumno seleccionado ya figura como participante en esa actividad, el **sistema** bloquea la duplicidad, muestra un aviso y regresa al **Paso 2**. |
| **`FA-02`** | **Paso 3** *(Usuario inexistente o sin perfil Alumno)* | Si el identificador introducido no corresponde a ningún estudiante activo de la universidad, el **sistema** informa del error y regresa al **Paso 2**. |
| **`FA-03`** | **Paso 1** *(Actividad en estado cerrada)* | Si la actividad ya ha sido cerrada por Secretaría, el **sistema** no permite añadir nuevos miembros y mantiene el estado de consulta. |
| **`FA-04`** | **Paso 2** *(Cancelación)* | Si el **organizador** cancela la inscripción antes de confirmar, el **sistema** descarta la operación y retorna al estado `ACTIVIDAD_ASIGNADA_ABIERTA`. |

---

## 3. Requisitos No Funcionales

Para garantizar la unicidad de las inscripciones y la integridad académica, el caso de uso `anadirMiembroActividad()` está sujeto a los siguientes criterios de calidad:

- **🛡️ Unicidad de inscripción ($100\%$):** El sistema debe impedir que un mismo alumno sea registrado dos veces dentro de la misma actividad extracurricular.
- **⚡ Tiempo de respuesta ($< 1\text{ s}$):** La búsqueda del alumno en el directorio y el alta de su participación deben completarse en menos de un segundo.

---

## 4. Diagrama de Estados Detallado (`anadirMiembroActividad()`)

El siguiente diagrama modela la lógica interna completa del caso de uso, diferenciando la inscripción exitosa (**verde**), la cancelación del organizador (**azul**) y los rechazos por alumno inexistente o inscripción duplicada (**rojo**).

<div align=center>

|![](https://github.com/Silviamontes43/26-27-IdSw1-SDR/blob/main/images/detallarCasosUso/diagramaEstadosAnadirMiembroActividad.svg)<hr>[Código fuente](https://github.com/Silviamontes43/26-27-IdSw1-SDR/blob/main/modelosUML/detallarCasoUso/estadosAnadirMiembroActividad.puml)|
|:-:|

</div>
