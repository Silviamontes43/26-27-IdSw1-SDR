# 📌 Especificación de Caso de Uso: `consultarActividadesAsignadas()`
---

## 1. Contexto del Estado del Sistema

El **Diagrama de Contexto** muestra la transición de alto nivel provocada por el caso de uso `consultarActividadesAsignadas()`. El sistema parte del estado **`INICIO_ABIERTO`** del organizador y transiciona al estado **`ACTIVIDADES_ASIGNADAS_ABIERTO`**, mostrando exclusivamente las actividades que tiene bajo su responsabilidad.

<div align=center>

|![](https://github.com/Silviamontes43/26-27-IdSw1-SDR/blob/main/images/detallarCasosUso/contextoConsultarActividadesAsignadas.svg)<hr>[Código fuente](https://github.com/Silviamontes43/26-27-IdSw1-SDR/blob/main/modelosUML/detallarCasoUso/contextoConsultarActividadesAsignadas.puml)|
|:-:|

</div>

---

## 2. Especificación Detallada: `consultarActividadesAsignadas()`

A continuación se detalla el contrato funcional y las reglas de visibilidad necesarias para que un organizador consulte las actividades extracurriculares que gestiona en la plataforma de **Actividades Extracurriculares (UNEATLÁNTICO)**.

### 📋 Ficha Técnica

| Atributo | Descripción |
| :--- | :--- |
| **Caso de Uso** | `consultarActividadesAsignadas()` |
| **Actor Principal** | **Organizador** |
| **Prioridad** | Alta (*Must Have*) |
| **Propósito** | Permitir al organizador visualizar el listado de actividades extracurriculares del curso actual que le han sido asignadas por Secretaría, distinguiendo entre actividades `abiertas` y `cerradas`. |
| **Precondiciones** | • El usuario está autenticado con el perfil exclusivo `Organizador`.<br>• El sistema se encuentra en el estado `INICIO_ABIERTO` (o `ACTIVIDADES_ASIGNADAS_ABIERTO`). |
| **Postcondiciones** | • El sistema muestra únicamente las actividades vinculadas al organizador autenticado.<br>• El sistema transiciona al estado `ACTIVIDADES_ASIGNADAS_ABIERTO`. |

---

### 🔄 Flujo de Eventos

La interacción sigue estrictamente el vocabulario de requisitos (sin referencias a componentes de interfaz gráfica ni intenciones internas del actor).

#### ✅ Flujo Principal (*Happy Path*)

| Paso | Interacción Actor — Sistema |
| :---: | :--- |
| **1** | El **organizador** solicita consultar sus actividades asignadas. |
| **2** | El **sistema** filtra el catálogo por el identificador del organizador autenticado y recupera las actividades del curso académico activo. |
| **3** | El **sistema** presenta las actividades asignadas indicando su nombre, categoría, roles disponibles, número de inscritos y estado (`abierta` o `cerrada`). |
| **4** | El caso de uso finaliza y el **sistema** transiciona al estado `ACTIVIDADES_ASIGNADAS_ABIERTO`. |

#### ⚠️ Flujos Alternativos y Excepciones

| Código | Punto de desviación | Descripción y resolución del sistema |
| :---: | :--- | :--- |
| **`FA-01`** | **Paso 2** *(Sin actividades asignadas)* | Si el organizador aún no tiene ninguna actividad asignada en el curso actual, el **sistema** muestra un aviso informativo indicando que no tiene actividades asignadas y finaliza en `ACTIVIDADES_ASIGNADAS_ABIERTO`. |

---

## 3. Requisitos No Funcionales

Para garantizar la confidencialidad y el aislamiento de datos entre distintos departamentos o actividades, el caso de uso `consultarActividadesAsignadas()` está sujeto a los siguientes criterios de calidad:

- **🔒 Aislamiento de datos ($100\%$):** El organizador únicamente debe visualizar las actividades en las que figura explícitamente como responsable asignado, sin acceso de edición a actividades de terceros.
- **⚡ Tiempo de respuesta ($< 1\text{ s}$):** La consulta de actividades asignadas debe resolverse en menos de un segundo.

---

## 4. Diagrama de Estados Detallado (`consultarActividadesAsignadas()`)

El siguiente diagrama modela la lógica interna completa del caso de uso, diferenciando la carga exitosa de actividades asignadas (**verde**) del estado sin asignaciones activas (**azul**).

<div align=center>

|![](https://github.com/Silviamontes43/26-27-IdSw1-SDR/blob/main/images/detallarCasosUso/diagramaEstadosConsultarActividadesAsignadas.svg)<hr>[Código fuente](https://github.com/Silviamontes43/26-27-IdSw1-SDR/blob/main/modelosUML/detallarCasoUso/estadosConsultarActividadesAsignadas.puml)|
|:-:|

</div>
