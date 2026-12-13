# 👥 Especificación de Caso de Uso: `consultarParticipantes()`
---

## 1. Contexto del Estado del Sistema

El **Diagrama de Contexto** muestra el comportamiento de alto nivel del caso de uso `consultarParticipantes()`. El sistema parte y retorna al estado estable **`ACTIVIDAD_ASIGNADA_ABIERTA`**, permitiendo al organizador revisar la relación completa de alumnos inscritos en una de sus actividades.

<div align=center>

|![](https://github.com/Silviamontes43/26-27-IdSw1-SDR/blob/main/images/detallarCasosUso/contextoConsultarParticipantes.svg)<hr>[Código fuente](https://github.com/Silviamontes43/26-27-IdSw1-SDR/blob/main/modelosUML/detallarCasoUso/contextoConsultarParticipantes.puml)|
|:-:|

</div>

---

## 2. Especificación Detallada: `consultarParticipantes()`

A continuación se detalla el contrato funcional y las condiciones operativas necesarias para que un organizador consulte los miembros inscritos en una actividad extracurricular en la plataforma de **Actividades Extracurriculares (UNEATLÁNTICO)**.

### 📋 Ficha Técnica

| Atributo | Descripción |
| :--- | :--- |
| **Caso de Uso** | `consultarParticipantes()` |
| **Actor Principal** | **Organizador** |
| **Prioridad** | Alta (*Must Have*) |
| **Propósito** | Visualizar la lista de alumnos inscritos en una actividad asignada al organizador, mostrando sus datos identificativos (`dni`, nombre, apellidos), el rol asignado, los créditos asociados y su estado de cumplimiento (`pendiente`, `apto` o `no apto`). |
| **Precondiciones** | • El usuario está autenticado con el perfil exclusivo `Organizador`.<br>• La actividad está asignada a dicho organizador.<br>• El sistema se encuentra en el estado `ACTIVIDAD_ASIGNADA_ABIERTA`. |
| **Postcondiciones** | • El sistema muestra el listado actualizado de participantes de la actividad junto con su estado de evaluación.<br>• El sistema permanece en el estado `ACTIVIDAD_ASIGNADA_ABIERTA`. |

---

### 🔄 Flujo de Eventos

La interacción sigue estrictamente el vocabulario de requisitos (sin referencias a componentes de interfaz gráfica ni intenciones internas del actor).

#### ✅ Flujo Principal (*Happy Path*)

| Paso | Interacción Actor — Sistema |
| :---: | :--- |
| **1** | El **organizador** solicita consultar los participantes de una actividad asignada. |
| **2** | El **sistema** recupera las participaciones vinculadas a dicha actividad junto con los datos de cada alumno, su rol y su estado de validación (`pendiente`, `apto` o `no apto`). |
| **3** | El **sistema** presenta la relación de participantes ordenada alfabéticamente y permite filtrarla por rol o estado de cumplimiento. |
| **4** | El caso de uso finaliza y el **sistema** permanece en el estado `ACTIVIDAD_ASIGNADA_ABIERTA`. |

#### ⚠️ Flujos Alternativos y Excepciones

| Código | Punto de desviación | Descripción y resolución del sistema |
| :---: | :--- | :--- |
| **`FA-01`** | **Paso 2** *(Actividad sin alumnos inscritos)* | Si la actividad todavía no tiene ningún alumno registrado, el **sistema** muestra un aviso informativo indicando que no hay participantes inscritos y permanece en `ACTIVIDAD_ASIGNADA_ABIERTA`. |

---

## 3. Requisitos No Funcionales

Para garantizar la exactitud y rapidez en el seguimiento de asistencia y participación, el caso de uso `consultarParticipantes()` está sujeto a los siguientes criterios de calidad:

- **⚡ Tiempo de respuesta ($< 1\text{ s}$):** La recuperación y presentación del listado de participantes debe completarse en menos de un segundo.
- **🎯 Consistencia de estado:** El listado debe reflejar en tiempo real cualquier cambio reciente en roles o validaciones de aptitud.

---

## 4. Diagrama de Estados Detallado (`consultarParticipantes()`)

El siguiente diagrama modela la lógica interna completa del caso de uso, diferenciando la visualización de participantes registrados (**verde**) de la consulta sobre una actividad sin inscritos (**azul**).

<div align=center>

|![](https://github.com/Silviamontes43/26-27-IdSw1-SDR/blob/main/images/detallarCasosUso/diagramaEstadosConsultarParticipantes.svg)<hr>[Código fuente](https://github.com/Silviamontes43/26-27-IdSw1-SDR/blob/main/modelosUML/detallarCasoUso/estadosConsultarParticipantes.puml)|
|:-:|

</div>
