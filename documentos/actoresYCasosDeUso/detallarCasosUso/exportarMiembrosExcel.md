# 📊 Especificación de Caso de Uso: `exportarMiembrosExcel()`
---

## 1. Contexto del Estado del Sistema

El **Diagrama de Contexto** muestra el comportamiento de alto nivel del caso de uso `exportarMiembrosExcel()`. El sistema parte y retorna al estado estable **`ACTIVIDAD_ASIGNADA_ABIERTA`** (o en consulta de actividad asignada), generando un fichero de hoja de cálculo con los participantes inscritos.

<div align=center>

|![](https://github.com/Silviamontes43/26-27-IdSw1-SDR/blob/main/images/detallarCasosUso/contextoExportarMiembrosExcel.svg)<hr>[Código fuente](https://github.com/Silviamontes43/26-27-IdSw1-SDR/blob/main/modelosUML/detallarCasoUso/contextoExportarMiembrosExcel.puml)|
|:-:|

</div>

---

## 2. Especificación Detallada: `exportarMiembrosExcel()`

A continuación se detalla el contrato funcional y la estructura de datos necesaria para exportar el listado de participantes de una actividad en la plataforma de **Actividades Extracurriculares (UNEATLÁNTICO)**.

### 📋 Ficha Técnica

| Atributo | Descripción |
| :--- | :--- |
| **Caso de Uso** | `exportarMiembrosExcel()` |
| **Actor Principal** | **Organizador** |
| **Prioridad** | Baja (*Could Have*) |
| **Propósito** | Generar y descargar un fichero en formato Excel (`.xlsx`) con el listado completo de alumnos inscritos en una actividad asignada al organizador, incluyendo `dni`, nombre, apellidos, correo institucional, rol de participación, créditos `ECTS` asociados y estado de evaluación (`pendiente`, `apto` o `no apto`). |
| **Precondiciones** | • El usuario está autenticado con el perfil exclusivo `Organizador`.<br>• La actividad está asignada a dicho organizador y cuenta con al menos un alumno inscrito.<br>• El sistema se encuentra en el estado `ACTIVIDAD_ASIGNADA_ABIERTA` (o `ACTIVIDAD_ASIGNADA_CERRADA`). |
| **Postcondiciones** | • El sistema genera y entrega el archivo `.xlsx` con los datos actualizados de todos los participantes.<br>• El sistema retorna al estado `ACTIVIDAD_ASIGNADA_ABIERTA`. |

---

### 🔄 Flujo de Eventos

La interacción sigue estrictamente el vocabulario de requisitos (sin referencias a componentes de interfaz gráfica ni intenciones internas del actor).

#### ✅ Flujo Principal (*Happy Path*)

| Paso | Interacción Actor — Sistema |
| :---: | :--- |
| **1** | El **organizador** solicita exportar a Excel el listado de participantes de su actividad asignada. |
| **2** | El **sistema** verifica que la actividad tenga al menos un participante inscrito. |
| **3** | El **sistema** recopila los datos de identificación, rol, créditos `ECTS` y estado de evaluación de todos los participantes y genera el archivo `.xlsx`. |
| **4** | El **sistema** entrega el archivo generado al organizador para su descarga. |
| **5** | El caso de uso finaliza y el **sistema** retorna al estado `ACTIVIDAD_ASIGNADA_ABIERTA`. |

#### ⚠️ Flujos Alternativos y Excepciones

| Código | Punto de desviación | Descripción y resolución del sistema |
| :---: | :--- | :--- |
| **`FA-01`** | **Paso 2** *(Actividad sin participantes inscritos)* | Si la actividad tiene 0 alumnos inscritos en ese momento, el **sistema** informa de que no hay registros para exportar, omite la generación del archivo y retorna a `ACTIVIDAD_ASIGNADA_ABIERTA`. |

---

## 3. Requisitos No Funcionales

Para facilitar el trabajo administrativo del profesorado y organizadores fuera de la plataforma, el caso de uso `exportarMiembrosExcel()` está sujeto a los siguientes criterios de calidad:

- **📄 Compatibilidad estándar (`.xlsx`):** El fichero exportado debe cumplir el estándar OpenXML (`.xlsx`) con codificación UTF-8 para preservar tildes y caracteres especiales en nombres y apellidos.
- **⚡ Tiempo de generación (menor de 2 s):** La creación y entrega del libro Excel debe completarse en menos de dos segundos.

---

## 4. Diagrama de Estados Detallado (`exportarMiembrosExcel()`)

El siguiente diagrama modela la lógica interna completa del caso de uso, diferenciando la generación y descarga del fichero Excel (**verde**) del aviso cuando la actividad no tiene inscritos (**azul**).

<div align=center>

|![](https://github.com/Silviamontes43/26-27-IdSw1-SDR/blob/main/images/detallarCasosUso/diagramaEstadosExportarMiembrosExcel.svg)<hr>[Código fuente](https://github.com/Silviamontes43/26-27-IdSw1-SDR/blob/main/modelosUML/detallarCasoUso/estadosExportarMiembrosExcel.puml)|
|:-:|

</div>
