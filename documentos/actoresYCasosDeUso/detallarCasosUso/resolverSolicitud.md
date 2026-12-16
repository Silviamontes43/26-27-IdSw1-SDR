# ⚖️ Especificación de Caso de Uso: `resolverSolicitud()`
---

## 1. Contexto del Estado del Sistema

El **Diagrama de Contexto** muestra el comportamiento de alto nivel del caso de uso `resolverSolicitud()`. El sistema parte y retorna al estado estable **`SOLICITUDES_GESTION_ABIERTO`**, permitiendo al secretario aprobar o denegar una solicitud académica pendiente tras verificar el expediente del alumno.

<div align=center>

|![](https://github.com/Silviamontes43/26-27-IdSw1-SDR/blob/main/images/detallarCasosUso/contextoResolverSolicitud.svg)<hr>[Código fuente](https://github.com/Silviamontes43/26-27-IdSw1-SDR/blob/main/modelosUML/detallarCasoUso/contextoResolverSolicitud.puml)|
|:-:|

</div>

---

## 2. Especificación Detallada: `resolverSolicitud()`

A continuación se detalla el contrato funcional y las reglas de negocio necesarias para que Secretaría resuelva las solicitudes de acreditación o convalidación de créditos en la plataforma de **Actividades Extracurriculares (UNEATLÁNTICO)**.

### 📋 Ficha Técnica

| Atributo | Descripción |
| :--- | :--- |
| **Caso de Uso** | `resolverSolicitud()` |
| **Actor Principal** | **Secretario** |
| **Prioridad** | Media (*Should Have*) |
| **Propósito** | Dictaminar sobre una solicitud académica en estado `PENDIENTE` (`ACREDITACION_HISTORIAL` o `CONVALIDACION_OPTATIVA`), cambiándola a `ACEPTADA` o `RECHAZADA`, registrando la justificación correspondiente y aplicando el efecto académico oportuno sobre el saldo de créditos del alumno. |
| **Precondiciones** | • El usuario está autenticado con el perfil exclusivo `Secretario`.<br>• La solicitud seleccionada existe y se encuentra en estado `PENDIENTE`.<br>• El sistema se encuentra en el estado `SOLICITUDES_GESTION_ABIERTO`. |
| **Postcondiciones** | • **Si es `ACEPTADA` (`ACREDITACION_HISTORIAL`):** se habilita la emisión del certificado oficial conjunto sin descontar créditos del saldo del alumno.<br>• **Si es `ACEPTADA` (`CONVALIDACION_OPTATIVA`):** se consolidan y descuentan definitivamente **6.0 ECTS** del saldo validable disponible del alumno.<br>• **Si es `RECHAZADA`:** se registra el motivo del rechazo y, si se trataba de una convalidación, se liberan los 6.0 ECTS previamente reservados.<br>• El sistema retorna al estado `SOLICITUDES_GESTION_ABIERTO`. |

---

### 🔄 Flujo de Eventos

La interacción sigue estrictamente el vocabulario de requisitos (sin referencias a componentes de interfaz gráfica ni intenciones internas del actor).

#### ✅ Flujo Principal (*Happy Path* — Aprobar Solicitud)

| Paso | Interacción Actor — Sistema |
| :---: | :--- |
| **1** | El **secretario** selecciona una solicitud en estado `PENDIENTE` para resolverla. |
| **2** | El **sistema** verifica que la solicitud siga en estado `PENDIENTE` y muestra los datos del trámite junto con el resumen de créditos validables del alumno. |
| **3** | El **secretario** selecciona la resolución `ACEPTADA`, añade opcionalmente observaciones administrativas y confirma. |
| **4** | El **sistema** registra la resolución con fecha y responsable: si es `CONVALIDACION_OPTATIVA` consolida el descuento de 6.0 ECTS del saldo disponible; si es `ACREDITACION_HISTORIAL` habilita la descarga del certificado oficial sin descontar créditos. |
| **5** | El caso de uso finaliza y el **sistema** retorna al estado `SOLICITUDES_GESTION_ABIERTO`. |

#### ⚠️ Flujos Alternativos y Excepciones

| Código | Punto de desviación | Descripción y resolución del sistema |
| :---: | :--- | :--- |
| **`FA-01`** | **Paso 3** *(Rechazar solicitud)* | Si el **secretario** selecciona la resolución `RECHAZADA`, el **sistema** exige introducir un motivo obligatorio de denegación; al confirmar, cambia el estado a `RECHAZADA` y libera los 6.0 ECTS reservados (en caso de convalidación), retornando a `SOLICITUDES_GESTION_ABIERTO`. |
| **`FA-02`** | **FA-01** *(Rechazo sin motivo)* | Si el **secretario** intenta confirmar un rechazo sin indicar el motivo de denegación, el **sistema** muestra un aviso de campo obligatorio y mantiene el formulario de resolución abierto. |
| **`FA-03`** | **Paso 2** *(Solicitud ya resuelta previamente)* | Si la solicitud ya fue resuelta con anterioridad (`ACEPTADA` o `RECHAZADA`), el **sistema** impide modificar su dictamen, muestra su estado definitivo y retorna a `SOLICITUDES_GESTION_ABIERTO`. |
| **`FA-04`** | **Paso 3** *(Cancelación)* | Si el **secretario** cancela antes de confirmar la resolución, el **sistema** mantiene la solicitud en estado `PENDIENTE` y retorna a `SOLICITUDES_GESTION_ABIERTO`. |

---

## 3. Requisitos No Funcionales

Para garantizar la seguridad administrativa y la exactitud del saldo académico tras cada resolución, el caso de uso `resolverSolicitud()` está sujeto a los siguientes criterios de calidad:

- **🛡️ Atomicidad transaccional ($100\%$):** El cambio de estado de la solicitud y el descuento o liberación de los 6.0 ECTS en el saldo del alumno deben ejecutarse dentro de una única transacción indivisible.
- **🔒 Inmutabilidad de resolución ($100\%$):** Una vez resuelta como `ACEPTADA` o `RECHAZADA`, la solicitud no puede volver a editarse ni revertirse.
- **⚡ Tiempo de respuesta (menor de 1 s):** El registro del dictamen y actualización del expediente deben completarse en menos de un segundo.

---

## 4. Diagrama de Estados Detallado (`resolverSolicitud()`)

El siguiente diagrama modela la lógica interna completa del caso de uso, diferenciando la aprobación o rechazo válido (**verde**), la cancelación del secretario (**azul**) y los bloqueos por solicitud ya resuelta o rechazo sin justificación (**rojo**).

<div align=center>

|![](https://github.com/Silviamontes43/26-27-IdSw1-SDR/blob/main/images/detallarCasosUso/diagramaEstadosResolverSolicitud.svg)<hr>[Código fuente](https://github.com/Silviamontes43/26-27-IdSw1-SDR/blob/main/modelosUML/detallarCasoUso/estadosResolverSolicitud.puml)|
|:-:|

</div>
