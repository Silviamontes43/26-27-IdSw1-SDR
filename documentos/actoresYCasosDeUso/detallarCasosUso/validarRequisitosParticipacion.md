# ✅ Especificación de Caso de Uso: `validarRequisitosParticipacion()`
---

## 1. Contexto del Estado del Sistema

El **Diagrama de Contexto** muestra la transición de alto nivel provocada por el caso de uso `validarRequisitosParticipacion()`. El sistema parte y retorna al estado estable **`ACTIVIDAD_ASIGNADA_ABIERTA`**, permitiendo al organizador evaluar si cada alumno inscrito cumple los requisitos exigidos para su rol.

<div align=center>

|![](https://github.com/Silviamontes43/26-27-IdSw1-SDR/blob/main/images/detallarCasosUso/contextoValidarRequisitosParticipacion.svg)<hr>[Código fuente](https://github.com/Silviamontes43/26-27-IdSw1-SDR/blob/main/modelosUML/detallarCasoUso/contextoValidarRequisitosParticipacion.puml)|
|:-:|

</div>

---

## 2. Especificación Detallada: `validarRequisitosParticipacion()`

A continuación se detalla el contrato funcional y las reglas de negocio necesarias para calificar el cumplimiento de requisitos de los participantes en una actividad extracurricular en la plataforma de **Actividades Extracurriculares (UNEATLÁNTICO)**.

### 📋 Ficha Técnica

| Atributo | Descripción |
| :--- | :--- |
| **Caso de Uso** | `validarRequisitosParticipacion()` |
| **Actor Principal** | **Organizador** |
| **Prioridad** | Alta (*Must Have*) |
| **Propósito** | Evaluar la participación de uno o varios alumnos inscritos en una actividad abierta asignada al organizador, estableciendo su estado de aptitud como `apto` o `no apto` en función de los requisitos definidos para su rol. |
| **Precondiciones** | • El usuario está autenticado con el perfil exclusivo `Organizador`.<br>• La actividad está asignada a dicho organizador y se encuentra en estado `abierta`.<br>• Existen alumnos inscritos en la actividad.<br>• El sistema se encuentra en el estado `ACTIVIDAD_ASIGNADA_ABIERTA`. |
| **Postcondiciones** | • El estado de aptitud de los participantes evaluados queda actualizado a `apto` o `no apto` (dejando de estar en `pendiente`).<br>• El sistema retorna al estado `ACTIVIDAD_ASIGNADA_ABIERTA`. |

---

### 🔄 Flujo de Eventos

La interacción sigue estrictamente el vocabulario de requisitos (sin referencias a componentes de interfaz gráfica ni intenciones internas del actor).

#### ✅ Flujo Principal (*Happy Path*)

| Paso | Interacción Actor — Sistema |
| :---: | :--- |
| **1** | El **organizador** solicita validar los requisitos de participación de los alumnos inscritos en su actividad abierta. |
| **2** | El **sistema** muestra los participantes junto con su rol, los requisitos exigidos para dicho rol y su estado de evaluación actual (`pendiente`, `apto` o `no apto`). |
| **3** | El **organizador** selecciona para uno o varios alumnos la calificación correspondiente (`apto` o `no apto`) y confirma la evaluación. |
| **4** | El **sistema** verifica que la actividad continúe en estado `abierta` y actualiza el estado de aptitud de cada alumno evaluado. |
| **5** | El caso de uso finaliza y el **sistema** retorna al estado `ACTIVIDAD_ASIGNADA_ABIERTA`. |

#### ⚠️ Flujos Alternativos y Excepciones

| Código | Punto de desviación | Descripción y resolución del sistema |
| :---: | :--- | :--- |
| **`FA-01`** | **Paso 1 o 4** *(Actividad en estado cerrada)* | **Regla de negocio:** si la actividad ha sido cerrada por Secretaría, el **sistema** bloquea la modificación de evaluaciones, informa de que la actividad está cerrada y mantiene el estado de consulta. |
| **`FA-02`** | **Paso 3** *(Cancelación)* | Si el **organizador** cancela antes de guardar los cambios, el **sistema** descarta las modificaciones no confirmadas y retorna al estado `ACTIVIDAD_ASIGNADA_ABIERTA`. |

---

## 3. Requisitos No Funcionales

Para garantizar la fiabilidad de las calificaciones académicas previas al cierre oficial de la actividad, el caso de uso `validarRequisitosParticipacion()` está sujeto a los siguientes criterios de calidad:

- **🛡️ Inmutabilidad tras cierre ($100\%$):** El sistema debe impedir que un organizador altere el estado `apto` / `no apto` una vez que Secretaría haya cerrado la actividad.
- **⚡ Tiempo de respuesta ($< 1\text{ s}$):** El registro de las evaluaciones individuales o en lote debe completarse en menos de un segundo.

---

## 4. Diagrama de Estados Detallado (`validarRequisitosParticipacion()`)

El siguiente diagrama modela la lógica interna completa del caso de uso, diferenciando la evaluación exitosa (**verde**), la cancelación del organizador (**azul**) y el bloqueo por actividad cerrada (**rojo**).

<div align=center>

|![](https://github.com/Silviamontes43/26-27-IdSw1-SDR/blob/main/images/detallarCasosUso/diagramaEstadosValidarRequisitosParticipacion.svg)<hr>[Código fuente](https://github.com/Silviamontes43/26-27-IdSw1-SDR/blob/main/modelosUML/detallarCasoUso/estadosValidarRequisitosParticipacion.puml)|
|:-:|

</div>
