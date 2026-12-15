# 📜 Especificación de Caso de Uso: `descargarDiploma()`
---

## 1. Contexto del Estado del Sistema

El **Diagrama de Contexto** muestra el comportamiento de alto nivel del caso de uso `descargarDiploma()`. El sistema parte y retorna al estado estable **`HISTORIAL_ABIERTO`**, permitiendo al alumno obtener el documento acreditativo oficial de una actividad superada.

<div align=center>

|![](https://github.com/Silviamontes43/26-27-IdSw1-SDR/blob/main/images/detallarCasosUso/contextoDescargarDiploma.svg)<hr>[Código fuente](https://github.com/Silviamontes43/26-27-IdSw1-SDR/blob/main/modelosUML/detallarCasoUso/contextoDescargarDiploma.puml)|
|:-:|

</div>

---

## 2. Especificación Detallada: `descargarDiploma()`

### 📋 Ficha Técnica

| Atributo | Descripción |
| :--- | :--- |
| **Caso de Uso** | `descargarDiploma()` |
| **Actor Principal** | **Alumno** |
| **Prioridad** | Media (*Should Have*) |
| **Propósito** | Generar y descargar en formato `PDF` el diploma acreditativo oficial de una actividad extracurricular en la que el alumno haya sido calificado como `apto` y cuya actividad haya sido cerrada oficialmente por Secretaría. |
| **Precondiciones** | • El usuario está autenticado con el perfil exclusivo `Alumno`.<br>• La participación pertenece al alumno autenticado.<br>• La actividad se encuentra en estado `cerrada` y la evaluación del alumno es `apto`.<br>• El sistema se encuentra en el estado `HISTORIAL_ABIERTO`. |
| **Postcondiciones** | • El sistema entrega el fichero `PDF` del diploma con su código único de verificación, datos del alumno, actividad, rol, créditos `ECTS` y fecha de emisión.<br>• El sistema retorna al estado `HISTORIAL_ABIERTO`. |

---

### 🔄 Flujo de Eventos

#### ✅ Flujo Principal (*Happy Path*)

| Paso | Interacción Actor — Sistema |
| :---: | :--- |
| **1** | El **alumno** selecciona una actividad superada de su historial y solicita descargar su diploma acreditativo. |
| **2** | El **sistema** verifica que la actividad esté en estado `cerrada` y que la calificación del alumno sea `apto`. |
| **3** | El **sistema** genera (o recupera) el diploma en formato `PDF` con los datos oficiales de la participación y su código de verificación. |
| **4** | El **sistema** entrega el archivo `PDF` al alumno para su descarga. |
| **5** | El caso de uso finaliza y el **sistema** retorna al estado `HISTORIAL_ABIERTO`. |

#### ⚠️ Flujos Alternativos y Excepciones

| Código | Punto de desviación | Descripción y resolución del sistema |
| :---: | :--- | :--- |
| **`FA-01`** | **Paso 2** *(Actividad aún `abierta` o evaluación `no apto` / `pendiente`)* | **Regla de negocio:** si la actividad no está cerrada o el alumno no tiene calificación `apto`, el **sistema** bloquea la emisión del diploma, informa del motivo y retorna a `HISTORIAL_ABIERTO`. |

---

## 3. Requisitos No Funcionales

- **🛡️ Autenticidad documental ($100\%$):** Cada diploma emitido debe incluir un identificador único de verificación y los datos exactos registrados al cierre de la actividad.
- **⚡ Tiempo de generación ($< 2\text{ s}$):** La generación y entrega del fichero `PDF` debe completarse en menos de dos segundos.

---

## 4. Diagrama de Estados Detallado (`descargarDiploma()`)

<div align=center>

|![](https://github.com/Silviamontes43/26-27-IdSw1-SDR/blob/main/images/detallarCasosUso/diagramaEstadosDescargarDiploma.svg)<hr>[Código fuente](https://github.com/Silviamontes43/26-27-IdSw1-SDR/blob/main/modelosUML/detallarCasoUso/estadosDescargarDiploma.puml)|
|:-:|

</div>
