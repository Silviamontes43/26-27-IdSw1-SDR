# 📑 Especificación de Caso de Uso: `solicitarAcreditacionHistorial()`
---

## 1. Contexto del Estado del Sistema

El **Diagrama de Contexto** muestra el comportamiento de alto nivel del caso de uso `solicitarAcreditacionHistorial()`. El sistema parte del estado **`HISTORIAL_ABIERTO`** y transiciona a **`SOLICITUDES_ABIERTO`** tras registrar la petición del alumno para su revisión por Secretaría (o permanece en **`HISTORIAL_ABIERTO`** si la petición es bloqueada o cancelada).

<div align=center>

|![](https://github.com/Silviamontes43/26-27-IdSw1-SDR/blob/main/images/detallarCasosUso/contextoSolicitarAcreditacionHistorial.svg)<hr>[Código fuente](https://github.com/Silviamontes43/26-27-IdSw1-SDR/blob/main/modelosUML/detallarCasoUso/contextoSolicitarAcreditacionHistorial.puml)|
|:-:|

</div>

---

## 2. Especificación Detallada: `solicitarAcreditacionHistorial()`

A continuación se detalla el contrato funcional y las reglas de negocio necesarias para solicitar un certificado acreditativo global en la plataforma de **Actividades Extracurriculares (UNEATLÁNTICO)**.

### 📋 Ficha Técnica

| Atributo | Descripción |
| :--- | :--- |
| **Caso de Uso** | `solicitarAcreditacionHistorial()` |
| **Actor Principal** | **Alumno** |
| **Prioridad** | Media (*Should Have*) |
| **Propósito** | Registrar una solicitud formal dirigida a Secretaría para obtener un certificado oficial conjunto de todas las actividades extracurriculares superadas en el historial del estudiante (sin consumir ni descontar créditos de su saldo). |
| **Precondiciones** | • El usuario está autenticado con el perfil exclusivo `Alumno`.<br>• El alumno dispone de al menos una actividad cerrada con calificación `apto` (mayor que 0 ECTS acumulados).<br>• El sistema se encuentra en el estado `HISTORIAL_ABIERTO`. |
| **Postcondiciones** | • Se crea una solicitud de tipo `ACREDITACION_HISTORIAL` en estado `PENDIENTE`.<br>• El saldo de créditos disponibles del alumno permanece intacto.<br>• El sistema transiciona al estado `SOLICITUDES_ABIERTO`. |

---

### 🔄 Flujo de Eventos

La interacción sigue estrictamente el vocabulario de requisitos (sin referencias a componentes de interfaz gráfica ni intenciones internas del actor).

#### ✅ Flujo Principal (*Happy Path*)

| Paso | Interacción Actor — Sistema |
| :---: | :--- |
| **1** | El **alumno** solicita la acreditación oficial de su historial extracurricular. |
| **2** | El **sistema** comprueba que el alumno posea al menos una actividad `cerrada` con estado `apto` (más de 0 ECTS) y no tenga otra solicitud de acreditación idéntica en estado `PENDIENTE`. |
| **3** | El **sistema** muestra el resumen de actividades superadas y solicita confirmación de envío. |
| **4** | El **alumno** confirma la solicitud. |
| **5** | El **sistema** registra la solicitud en estado `PENDIENTE` sin descontar créditos y transiciona a `SOLICITUDES_ABIERTO`. |

#### ⚠️ Flujos Alternativos y Excepciones

| Código | Punto de desviación | Descripción y resolución del sistema |
| :---: | :--- | :--- |
| **`FA-01`** | **Paso 2** *(0 ECTS acumulados)* | **Regla de negocio:** si el alumno no tiene ninguna actividad cerrada como `apto`, el **sistema** bloquea la solicitud, informa de que requiere más de 0 ECTS y retorna a `HISTORIAL_ABIERTO`. |
| **`FA-02`** | **Paso 2** *(Solicitud pendiente duplicada)* | Si ya existe una solicitud de acreditación en estado `PENDIENTE`, el **sistema** informa de que ya está en trámite y retorna a `HISTORIAL_ABIERTO`. |
| **`FA-03`** | **Paso 4** *(Cancelación)* | Si el **alumno** cancela el envío antes de confirmar, el **sistema** descarta la petición y retorna a `HISTORIAL_ABIERTO`. |

---

## 3. Requisitos No Funcionales

Para garantizar la correcta gestión del saldo académico del estudiante, el caso de uso `solicitarAcreditacionHistorial()` está sujeto a los siguientes criterios de calidad:

- **🛡️ Preservación de saldo ($100\%$):** La solicitud de acreditación de historial nunca debe restar créditos del balance validable del alumno.
- **⚡ Tiempo de respuesta (< 1 s):** El registro de la solicitud debe completarse en menos de un segundo.

---

## 4. Diagrama de Estados Detallado (`solicitarAcreditacionHistorial()`)

El siguiente diagrama modela la lógica interna completa del caso de uso, diferenciando el registro exitoso de la solicitud (**verde**), la cancelación del alumno (**azul**) y el bloqueo por falta de créditos o solicitud duplicada (**rojo**).

<div align=center>

|![](https://github.com/Silviamontes43/26-27-IdSw1-SDR/blob/main/images/detallarCasosUso/diagramaEstadosSolicitarAcreditacionHistorial.svg)<hr>[Código fuente](https://github.com/Silviamontes43/26-27-IdSw1-SDR/blob/main/modelosUML/detallarCasoUso/estadosSolicitarAcreditacionHistorial.puml)|
|:-:|

</div>
