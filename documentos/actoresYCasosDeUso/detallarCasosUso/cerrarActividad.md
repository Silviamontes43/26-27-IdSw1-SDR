# 🔒 Especificación de Caso de Uso: `cerrarActividad()`
---

## 1. Contexto del Estado del Sistema

El **Diagrama de Contexto** muestra la transición de alto nivel provocada por el caso de uso `cerrarActividad()`. El sistema parte del estado **`ACTIVIDAD_ABIERTA`** y transiciona al estado **`ACTIVIDAD_CERRADA`**, consolidando definitivamente los créditos `ECTS` en el expediente de los alumnos calificados como `apto`.

<div align=center>

|![](https://github.com/Silviamontes43/26-27-IdSw1-SDR/blob/main/images/detallarCasosUso/contextoCerrarActividad.svg)<hr>[Código fuente](https://github.com/Silviamontes43/26-27-IdSw1-SDR/blob/main/modelosUML/detallarCasoUso/contextoCerrarActividad.puml)|
|:-:|

</div>

---

## 2. Especificación Detallada: `cerrarActividad()`

A continuación se detalla el contrato funcional y las reglas de negocio críticas necesarias para cerrar oficialmente una actividad extracurricular en la plataforma de **Actividades Extracurriculares (UNEATLÁNTICO)**.

### 📋 Ficha Técnica

| Atributo | Descripción |
| :--- | :--- |
| **Caso de Uso** | `cerrarActividad()` |
| **Actor Principal** | **Secretario** |
| **Prioridad** | Alta (*Must Have*) |
| **Propósito** | Cerrar oficialmente una actividad extracurricular abierta, bloqueando nuevas inscripciones o evaluaciones ordinarias, y consolidando los créditos `ECTS` obtenidos en el historial extracurricular de los alumnos calificados como `apto` (respetando el tope máximo de créditos por categoría). |
| **Precondiciones** | • El usuario está autenticado con el perfil exclusivo `Secretario`.<br>• La actividad se encuentra en estado `abierta`.<br>• Ningún participante inscrito en la actividad permanece con estado de evaluación `pendiente`.<br>• El sistema se encuentra en el estado `ACTIVIDAD_ABIERTA`. |
| **Postcondiciones** | • El estado de la actividad pasa de `abierta` a `cerrada`.<br>• Los alumnos con estado `apto` incorporan la actividad y sus créditos validables a su historial oficial y habilitan la descarga de su diploma.<br>• El sistema transiciona al estado `ACTIVIDAD_CERRADA`. |

---

### 🔄 Flujo de Eventos

La interacción sigue estrictamente el vocabulario de requisitos (sin referencias a componentes de interfaz gráfica ni intenciones internas del actor).

#### ✅ Flujo Principal (*Happy Path*)

| Paso | Interacción Actor — Sistema |
| :---: | :--- |
| **1** | El **secretario** solicita cerrar una actividad extracurricular abierta. |
| **2** | El **sistema** verifica que no existan participantes con estado `pendiente` de evaluación dentro de la actividad. |
| **3** | El **sistema** presenta un resumen de cierre (total de inscritos, alumnos `apto` y `no apto`) y solicita confirmación definitiva. |
| **4** | El **secretario** confirma el cierre de la actividad. |
| **5** | El **sistema** cambia el estado de la actividad a `cerrada`, consolida los créditos en el historial de los alumnos `apto` (aplicando el límite máximo de su categoría) y habilita sus diplomas. |
| **6** | El caso de uso finaliza y el **sistema** transiciona al estado `ACTIVIDAD_CERRADA`. |

#### ⚠️ Flujos Alternativos y Excepciones

| Código | Punto de desviación | Descripción y resolución del sistema |
| :---: | :--- | :--- |
| **`FA-01`** | **Paso 2** *(Participantes en estado `pendiente`)* | **Regla de negocio:** si al menos un alumno inscrito sigue en estado `pendiente`, el **sistema** bloquea el cierre, muestra la relación de alumnos sin evaluar y mantiene la actividad en `ACTIVIDAD_ABIERTA`. |
| **`FA-02`** | **Paso 4** *(Cancelación)* | Si el **secretario** cancela la confirmación del cierre, el **sistema** mantiene la actividad en estado `abierta` y retorna a `ACTIVIDAD_ABIERTA`. |

---

## 3. Requisitos No Funcionales

Para garantizar la exactitud académica en el cómputo de créditos y la atomicidad del cierre, el caso de uso `cerrarActividad()` está sujeto a los siguientes criterios de calidad:

- **🛡️ Atomicidad transaccional ($100\%$):** El cambio de estado de la actividad a `cerrada` y la consolidación de créditos en el expediente de todos los alumnos `apto` deben ejecutarse en una única transacción indivisible.
- **🎯 Precisión en el cómputo de topes (`ECTS`):** El sistema debe calcular con exactitud los créditos validables de cada alumno sin superar nunca el tope máximo definido para la categoría de la actividad.
- **⚡ Tiempo de respuesta ($< 2\text{ s}$):** El cierre de la actividad y actualización de historiales debe completarse en menos de dos segundos.

---

## 4. Diagrama de Estados Detallado (`cerrarActividad()`)

El siguiente diagrama modela la lógica interna completa del caso de uso, diferenciando el cierre y consolidación exitosa (**verde**), la cancelación del secretario (**azul**) y el bloqueo por existir participantes pendientes de evaluación (**rojo**).

<div align=center>

|![](https://github.com/Silviamontes43/26-27-IdSw1-SDR/blob/main/images/detallarCasosUso/diagramaEstadosCerrarActividad.svg)<hr>[Código fuente](https://github.com/Silviamontes43/26-27-IdSw1-SDR/blob/main/modelosUML/detallarCasoUso/estadosCerrarActividad.puml)|
|:-:|

</div>
