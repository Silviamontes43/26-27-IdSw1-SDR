# 📋 Especificación de Caso de Uso: `consultarActividades()`
---

## 1. Contexto del Estado del Sistema

El **Diagrama de Contexto** muestra la transición de alto nivel provocada por el caso de uso `consultarActividades()`. El sistema parte del estado **`INICIO_ABIERTO`** del secretario (o permanece en **`ACTIVIDADES_ABIERTO`** al aplicar filtros o seleccionar una actividad) y permite acceder al catálogo completo de actividades extracurriculares.

<div align=center>

|![](https://github.com/Silviamontes43/26-27-IdSw1-SDR/blob/main/images/detallarCasosUso/contextoConsultarActividades.svg)<hr>[Código fuente](https://github.com/Silviamontes43/26-27-IdSw1-SDR/blob/main/modelosUML/detallarCasoUso/contextoConsultarActividades.puml)|
|:-:|

</div>

---

## 2. Especificación Detallada: `consultarActividades()`

A continuación se detalla el contrato funcional y las condiciones operativas necesarias para que el secretario consulte y filtre las actividades extracurriculares registradas en la plataforma de **Actividades Extracurriculares (UNEATLÁNTICO)**.

### 📋 Ficha Técnica

| Atributo | Descripción |
| :--- | :--- |
| **Caso de Uso** | `consultarActividades()` |
| **Actor Principal** | **Secretario** |
| **Prioridad** | Alta (*Must Have*) |
| **Propósito** | Visualizar el catálogo completo de actividades extracurriculares de la universidad, filtrando por curso académico, categoría o estado (`abierta` / `cerrada`), y consultar la ficha detallada de cada una. |
| **Precondiciones** | • El usuario está autenticado con el perfil exclusivo `Secretario`.<br>• El sistema se encuentra en el estado `INICIO_ABIERTO` o `ACTIVIDADES_ABIERTO`. |
| **Postcondiciones** | • El sistema muestra el listado actualizado de actividades que cumplen los criterios aplicados (o el detalle de la actividad seleccionada).<br>• El sistema queda situado en el estado `ACTIVIDADES_ABIERTO` (o transiciona al estado de detalle correspondiente si selecciona una actividad). |

---

### 🔄 Flujo de Eventos

La interacción sigue estrictamente el vocabulario de requisitos (sin referencias a componentes de interfaz gráfica ni intenciones internas del actor).

#### ✅ Flujo Principal (*Happy Path*)

| Paso | Interacción Actor — Sistema |
| :---: | :--- |
| **1** | El **secretario** solicita consultar el catálogo de actividades extracurriculares. |
| **2** | El **sistema** recupera las actividades registradas en el curso académico actual y las presenta junto con su categoría, organizador asignado y estado (`abierta` o `cerrada`). |
| **3** | El **secretario** aplica opcionalmente criterios de filtrado (por curso académico, categoría, estado o nombre) o selecciona una actividad para ver su detalle. |
| **4** | El **sistema** actualiza la vista con los resultados coincidentes o carga la ficha de la actividad seleccionada. |
| **5** | El caso de uso finaliza quedando el **sistema** en el estado `ACTIVIDADES_ABIERTO`. |

#### ⚠️ Flujos Alternativos y Excepciones

| Código | Punto de desviación | Descripción y resolución del sistema |
| :---: | :--- | :--- |
| **`FA-01`** | **Paso 2 o 4** *(Sin actividades registradas o sin coincidencias)* | Si no existen actividades dadas de alta o ninguna cumple los filtros aplicados, el **sistema** presenta un mensaje informativo indicando que no hay actividades disponibles y mantiene el estado `ACTIVIDADES_ABIERTO`. |

---

## 3. Requisitos No Funcionales

Para garantizar una gestión ágil del catálogo académico, el caso de uso `consultarActividades()` está sujeto a los siguientes criterios de calidad:

- **⚡ Tiempo de respuesta ($< 1\text{ s}$):** La carga inicial del catálogo y la aplicación de filtros deben ejecutarse en menos de un segundo.
- **🎯 Completitud de información:** Cada registro del listado debe mostrar inequívocamente su estado (`abierta` o `cerrada`), categoría reglamentaria y curso académico.

---

## 4. Diagrama de Estados Detallado (`consultarActividades()`)

El siguiente diagrama modela la lógica interna completa del caso de uso, diferenciando la consulta exitosa y el filtrado (**verde**) de los escenarios sin resultados disponibles (**azul**).

<div align=center>

|![](https://github.com/Silviamontes43/26-27-IdSw1-SDR/blob/main/images/detallarCasosUso/diagramaEstadosConsultarActividades.svg)<hr>[Código fuente](https://github.com/Silviamontes43/26-27-IdSw1-SDR/blob/main/modelosUML/detallarCasoUso/estadosConsultarActividades.puml)|
|:-:|

</div>
