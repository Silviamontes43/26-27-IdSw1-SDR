# 🎓 Especificación de Caso de Uso: `solicitarConvalidacionOptativa()`
---

## 1. Contexto del Estado del Sistema

El **Diagrama de Contexto** muestra el comportamiento de alto nivel del caso de uso `solicitarConvalidacionOptativa()`. El sistema parte del estado **`HISTORIAL_ABIERTO`** y transiciona a **`SOLICITUDES_ABIERTO`** tras validar que el alumno cumple el mínimo reglamentario de 6.0 ECTS validables (o permanece en **`HISTORIAL_ABIERTO`** si no alcanza el saldo requerido o cancela).

<div align=center>

|![](https://github.com/Silviamontes43/26-27-IdSw1-SDR/blob/main/images/detallarCasosUso/contextoSolicitarConvalidacionOptativa.svg)<hr>[Código fuente](https://github.com/Silviamontes43/26-27-IdSw1-SDR/blob/main/modelosUML/detallarCasoUso/contextoSolicitarConvalidacionOptativa.puml)|
|:-:|

</div>

---

## 2. Especificación Detallada: `solicitarConvalidacionOptativa()`

A continuación se detalla el contrato funcional y las reglas de negocio necesarias para solicitar el canje de créditos por una asignatura optativa en la plataforma de **Actividades Extracurriculares (UNEATLÁNTICO)**.

### 📋 Ficha Técnica

| Atributo | Descripción |
| :--- | :--- |
| **Caso de Uso** | `solicitarConvalidacionOptativa()` |
| **Actor Principal** | **Alumno** |
| **Prioridad** | Media (*Should Have*) |
| **Propósito** | Solicitar a Secretaría el reconocimiento académico de 6.0 ECTS por una asignatura optativa del plan de estudios del alumno mediante el canje de créditos extracurriculares validables disponibles. |
| **Precondiciones** | • El usuario está autenticado con el perfil exclusivo `Alumno`.<br>• El alumno dispone de al menos **6.0 ECTS validables disponibles** (tras aplicar los topes por categoría y descontar canjes previos).<br>• El sistema se encuentra en el estado `HISTORIAL_ABIERTO`. |
| **Postcondiciones** | • Se registra una solicitud de tipo `CONVALIDACION_OPTATIVA` en estado `PENDIENTE` vinculada a 6.0 ECTS.<br>• Los 6.0 ECTS quedan reservados/comprometidos a la espera de resolución por Secretaría.<br>• El sistema transiciona al estado `SOLICITUDES_ABIERTO`. |

---

### 🔄 Flujo de Eventos

La interacción sigue estrictamente el vocabulario de requisitos (sin referencias a componentes de interfaz gráfica ni intenciones internas del actor).

#### ✅ Flujo Principal (*Happy Path*)

| Paso | Interacción Actor — Sistema |
| :---: | :--- |
| **1** | El **alumno** solicita la convalidación de una asignatura optativa mediante sus créditos extracurriculares. |
| **2** | El **sistema** calcula el saldo disponible de créditos validables (aplicando los topes máximos por categoría) y comprueba que sea igual o superior a 6.0 ECTS. |
| **3** | El **sistema** presenta el desglose de los 6.0 ECTS que se canjearán si la solicitud es aprobada y solicita confirmación. |
| **4** | El **alumno** confirma el envío de la solicitud. |
| **5** | El **sistema** registra la solicitud en estado `PENDIENTE`, reserva los 6.0 ECTS del saldo disponible y transiciona a `SOLICITUDES_ABIERTO`. |

#### ⚠️ Flujos Alternativos y Excepciones

| Código | Punto de desviación | Descripción y resolución del sistema |
| :---: | :--- | :--- |
| **`FA-01`** | **Paso 2** *(Saldo disponible inferior a 6.0 ECTS)* | **Regla de negocio:** si los créditos validables disponibles son menores de 6.0 ECTS, el **sistema** bloquea la solicitud, indica los créditos actuales y los restantes necesarios, y retorna a `HISTORIAL_ABIERTO`. |
| **`FA-02`** | **Paso 4** *(Cancelación)* | Si el **alumno** cancela la confirmación, el **sistema** no reserva créditos ni crea solicitud, retornando a `HISTORIAL_ABIERTO`. |

---

## 3. Requisitos No Funcionales

Para garantizar el cumplimiento normativo en el reconocimiento de créditos optativos, el caso de uso `solicitarConvalidacionOptativa()` está sujeto a los siguientes criterios de calidad:

- **📐 Aplicación estricta de topes (`ECTS`):** El sistema debe verificar que los 6.0 ECTS provienen de créditos validables reales tras aplicar los topes de cada categoría, nunca de excedentes no computables.
- **🛡️ Reserva atómica ($100\%$):** Mientras la solicitud esté `PENDIENTE`, esos 6.0 ECTS no pueden comprometerse en una segunda solicitud simultánea.

---

## 4. Diagrama de Estados Detallado (`solicitarConvalidacionOptativa()`)

El siguiente diagrama modela la lógica interna completa del caso de uso, diferenciando el registro y reserva de créditos (**verde**), la cancelación del alumno (**azul**) y el rechazo por saldo validable insuficiente (**rojo**).

<div align=center>

|![](https://github.com/Silviamontes43/26-27-IdSw1-SDR/blob/main/images/detallarCasosUso/diagramaEstadosSolicitarConvalidacionOptativa.svg)<hr>[Código fuente](https://github.com/Silviamontes43/26-27-IdSw1-SDR/blob/main/modelosUML/detallarCasoUso/estadosSolicitarConvalidacionOptativa.puml)|
|:-:|

</div>
