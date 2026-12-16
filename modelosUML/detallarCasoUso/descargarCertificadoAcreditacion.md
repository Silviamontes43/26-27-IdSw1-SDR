# 🏅 Especificación de Caso de Uso: `descargarCertificadoAcreditacion()`
---

## 1. Contexto del Estado del Sistema

El **Diagrama de Contexto** muestra el comportamiento de alto nivel del caso de uso `descargarCertificadoAcreditacion()`. El sistema parte y retorna al estado estable **`SOLICITUDES_ABIERTO`**, permitiendo al alumno descargar en `PDF` el certificado conjunto de acreditación una vez aprobada su solicitud por Secretaría.

<div align=center>

|![](https://github.com/Silviamontes43/26-27-IdSw1-SDR/blob/main/images/detallarCasosUso/contextoDescargarCertificadoAcreditacion.svg)<hr>[Código fuente](https://github.com/Silviamontes43/26-27-IdSw1-SDR/blob/main/modelosUML/detallarCasoUso/contextoDescargarCertificadoAcreditacion.puml)|
|:-:|

</div>

---

## 2. Especificación Detallada: `descargarCertificadoAcreditacion()`

A continuación se detalla el contrato funcional y las reglas de negocio necesarias para obtener el certificado oficial conjunto de actividades extracurriculares en la plataforma de **Actividades Extracurriculares (UNEATLÁNTICO)**.

### 📋 Ficha Técnica

| Atributo | Descripción |
| :--- | :--- |
| **Caso de Uso** | `descargarCertificadoAcreditacion()` |
| **Actor Principal** | **Alumno** |
| **Prioridad** | Baja (*Could Have*) |
| **Propósito** | Generar y descargar en formato `PDF` el certificado institucional conjunto que acredita todas las actividades extracurriculares superadas (`apto`) incluidas en una solicitud de tipo `ACREDITACION_HISTORIAL` aprobada por Secretaría. |
| **Precondiciones** | • El usuario está autenticado con el perfil exclusivo `Alumno`.<br>• La solicitud pertenece al alumno, es de tipo `ACREDITACION_HISTORIAL` y se encuentra en estado `ACEPTADA`.<br>• El sistema se encuentra en el estado `SOLICITUDES_ABIERTO`. |
| **Postcondiciones** | • El sistema entrega el fichero `PDF` del certificado oficial conjunto con el listado de actividades superadas, total de créditos acreditados, fecha de resolución y código único de verificación.<br>• El sistema retorna al estado `SOLICITUDES_ABIERTO`. |

---

### 🔄 Flujo de Eventos

La interacción sigue estrictamente el vocabulario de requisitos (sin referencias a componentes de interfaz gráfica ni intenciones internas del actor).

#### ✅ Flujo Principal (*Happy Path*)

| Paso | Interacción Actor — Sistema |
| :---: | :--- |
| **1** | El **alumno** selecciona una solicitud de acreditación de historial aprobada y solicita descargar su certificado oficial. |
| **2** | El **sistema** verifica que la solicitud sea de tipo `ACREDITACION_HISTORIAL` y que su estado sea `ACEPTADA`. |
| **3** | El **sistema** genera (o recupera) el documento `PDF` con la relación oficial de actividades superadas, los créditos acumulados, la validación de Secretaría y su código de verificación. |
| **4** | El **sistema** entrega el archivo `PDF` al alumno para su descarga. |
| **5** | El caso de uso finaliza y el **sistema** retorna al estado `SOLICITUDES_ABIERTO`. |

#### ⚠️ Flujos Alternativos y Excepciones

| Código | Punto de desviación | Descripción y resolución del sistema |
| :---: | :--- | :--- |
| **`FA-01`** | **Paso 2** *(Solicitud en estado `PENDIENTE` o `RECHAZADA`)* | **Regla de negocio:** si la solicitud aún no ha sido aprobada por Secretaría (`PENDIENTE`) o fue denegada (`RECHAZADA`), el **sistema** bloquea la generación del certificado, informa del estado actual y retorna a `SOLICITUDES_ABIERTO`. |

---

## 3. Requisitos No Funcionales

Para garantizar la validez oficial y disponibilidad de los certificados conjuntos emitidos, el caso de uso `descargarCertificadoAcreditacion()` está sujeto a los siguientes criterios de calidad:

- **🛡️ Integridad histórica ($100\%$):** El certificado debe reflejar exactamente las actividades superadas consolidadas en el momento en que Secretaría aprobó la solicitud, junto con su código único de verificación.
- **⚡ Tiempo de generación (menor de 2 s):** La generación y descarga del fichero `PDF` debe completarse en menos de dos segundos.

---

## 4. Diagrama de Estados Detallado (`descargarCertificadoAcreditacion()`)

El siguiente diagrama modela la lógica interna completa del caso de uso, diferenciando la entrega del certificado oficial (**verde**) del bloqueo cuando la solicitud no consta como `ACEPTADA` (**rojo**).

<div align=center>

|![](https://github.com/Silviamontes43/26-27-IdSw1-SDR/blob/main/images/detallarCasosUso/diagramaEstadosDescargarCertificadoAcreditacion.svg)<hr>[Código fuente](https://github.com/Silviamontes43/26-27-IdSw1-SDR/blob/main/modelosUML/detallarCasoUso/estadosDescargarCertificadoAcreditacion.puml)|
|:-:|

</div>
