# 🎓 Especificación de Caso de Uso: `consultarHistorialExtracurricular()`
---

## 1. Contexto del Estado del Sistema

El **Diagrama de Contexto** muestra la transición de alto nivel provocada por el caso de uso `consultarHistorialExtracurricular()`. El sistema parte del estado **`INICIO_ABIERTO`** del alumno y transiciona al estado **`HISTORIAL_ABIERTO`**, permitiéndole visualizar sus actividades realizadas y el desglose de créditos acumulados.

<div align=center>

|![](https://github.com/Silviamontes43/26-27-IdSw1-SDR/blob/main/images/detallarCasosUso/contextoConsultarHistorialExtracurricular.svg)<hr>[Código fuente](https://github.com/Silviamontes43/26-27-IdSw1-SDR/blob/main/modelosUML/detallarCasoUso/contextoConsultarHistorialExtracurricular.puml)|
|:-:|

</div>

---

## 2. Especificación Detallada: `consultarHistorialExtracurricular()`

A continuación se detalla el contrato funcional y las reglas de cálculo necesarias para que un estudiante consulte su expediente extracurricular en la plataforma de **Actividades Extracurriculares (UNEATLÁNTICO)**.

### 📋 Ficha Técnica

| Atributo | Descripción |
| :--- | :--- |
| **Caso de Uso** | `consultarHistorialExtracurricular()` |
| **Actor Principal** | **Alumno** |
| **Prioridad** | Alta (*Must Have*) |
| **Propósito** | Permitir al alumno consultar todas las actividades extracurriculares en las que ha participado a lo largo de su trayectoria académica, visualizando su rol, estado (`pendiente`, `apto`, `no apto`), créditos obtenidos por actividad, créditos computables por categoría (aplicando los topes máximos) y créditos totales acumulados. |
| **Precondiciones** | • El usuario está autenticado con el perfil exclusivo `Alumno`.<br>• El sistema se encuentra en el estado `INICIO_ABIERTO`. |
| **Postcondiciones** | • El sistema muestra el historial completo del alumno con el desglose de actividades y el balance de créditos por categoría y total.<br>• El sistema transiciona al estado `HISTORIAL_ABIERTO`. |

---

### 🔄 Flujo de Eventos

La interacción sigue estrictamente el vocabulario de requisitos (sin referencias a componentes de interfaz gráfica ni intenciones internas del actor).

#### ✅ Flujo Principal (*Happy Path*)

| Paso | Interacción Actor — Sistema |
| :---: | :--- |
| **1** | El **alumno** solicita consultar su historial extracurricular. |
| **2** | El **sistema** recupera todas las participaciones vinculadas al `dni` del alumno junto con la información de cada actividad, categoría, rol desempeñado y estado de evaluación. |
| **3** | El **sistema** calcula los créditos obtenidos en actividades `cerradas` con calificación `apto`, aplicando el tope máximo permitido por cada categoría del reglamento y sumando el total validable. |
| **4** | El **sistema** presenta el listado detallado de participaciones y el resumen de créditos acumulados por categoría y total. |
| **5** | El caso de uso finaliza y el **sistema** transiciona al estado `HISTORIAL_ABIERTO`. |

#### ⚠️ Flujos Alternativos y Excepciones

| Código | Punto de desviación | Descripción y resolución del sistema |
| :---: | :--- | :--- |
| **`FA-01`** | **Paso 2** *(Alumno sin participaciones registradas)* | Si el alumno aún no ha participado en ninguna actividad extracurricular, el **sistema** muestra su contador de créditos a $0.0$ e informa de que no existen actividades en su historial, finalizando en `HISTORIAL_ABIERTO`. |

---

## 3. Requisitos No Funcionales

Para garantizar la transparencia académica y exactitud en el cómputo de reconocimiento de créditos, el caso de uso `consultarHistorialExtracurricular()` está sujeto a los siguientes criterios de calidad:

- **🎯 Exactitud de cálculo ($100\%$):** El sistema debe distinguir claramente entre créditos brutos superados y créditos efectivamente computables tras aplicar el tope máximo de cada categoría, sin contabilizar actividades `abiertas` ni calificaciones `pendiente` o `no apto`.
- **🔒 Privacidad de expediente ($100\%$):** El alumno únicamente puede consultar su propio historial extracurricular asociado a su sesión autenticada.
- **⚡ Tiempo de respuesta ($< 1\text{ s}$):** La recuperación del expediente y cálculo del balance de créditos debe completarse en menos de un segundo.

---

## 4. Diagrama de Estados Detallado (`consultarHistorialExtracurricular()`)

El siguiente diagrama modela la lógica interna completa del caso de uso, diferenciando la visualización del historial con participaciones (**verde**) del historial vacío inicial (**azul**).

<div align=center>

|![](https://github.com/Silviamontes43/26-27-IdSw1-SDR/blob/main/images/detallarCasosUso/diagramaEstadosConsultarHistorialExtracurricular.svg)<hr>[Código fuente](https://github.com/Silviamontes43/26-27-IdSw1-SDR/blob/main/modelosUML/detallarCasoUso/estadosConsultarHistorialExtracurricular.puml)|
|:-:|

</div>
