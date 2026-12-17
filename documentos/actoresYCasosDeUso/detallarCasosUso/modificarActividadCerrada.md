# 🔐 Especificación de Caso de Uso: `modificarActividadCerrada()`
---

## 1. Contexto del Estado del Sistema

El **Diagrama de Contexto** muestra el comportamiento de alto nivel del caso de uso `modificarActividadCerrada()`. El sistema parte y retorna al estado estable **`ACTIVIDAD_CERRADA`**, habilitando exclusivamente a Secretaría para efectuar rectificaciones excepcionales tras el cierre oficial del acta.

<div align=center>

|![](https://github.com/Silviamontes43/26-27-IdSw1-SDR/blob/main/images/detallarCasosUso/contextoModificarActividadCerrada.svg)<hr>[Código fuente](https://github.com/Silviamontes43/26-27-IdSw1-SDR/blob/main/modelosUML/detallarCasoUso/contextoModificarActividadCerrada.puml)|
|:-:|

</div>

---

## 2. Especificación Detallada: `modificarActividadCerrada()`

A continuación se detalla el contrato funcional y las salvaguardas de auditoría necesarias para corregir excepcionalmente una actividad ya cerrada en la plataforma de **Actividades Extracurriculares (UNEATLÁNTICO)**.

### 📋 Ficha Técnica

| Atributo | Descripción |
| :--- | :--- |
| **Caso de Uso** | `modificarActividadCerrada()` |
| **Actor Principal** | **Secretario** |
| **Prioridad** | Baja (*Could Have*) |
| **Propósito** | Permitir a Secretaría realizar correcciones excepcionales sobre una actividad que ya se encuentra en estado `cerrada` (subsanación de datos descriptivos, corrección del rol asignado a un alumno o rectificación de una calificación `apto` / `no apto`), dejando constancia obligatoria del motivo de la modificación. |
| **Precondiciones** | • El usuario está autenticado con el perfil exclusivo `Secretario`.<br>• La actividad seleccionada se encuentra en estado `cerrada`.<br>• El sistema se encuentra en el estado `ACTIVIDAD_CERRADA`. |
| **Postcondiciones** | • Los datos o calificaciones rectificados quedan actualizados manteniendo la actividad en estado `cerrada`.<br>• Se registra la auditoría de la corrección (fecha, secretario responsable y justificación obligatoria) y se recalculan los créditos `ECTS` afectados.<br>• El sistema retorna al estado `ACTIVIDAD_CERRADA`. |

---

### 🔄 Flujo de Eventos

La interacción sigue estrictamente el vocabulario de requisitos (sin referencias a componentes de interfaz gráfica ni intenciones internas del actor).

#### ✅ Flujo Principal (*Happy Path*)

| Paso | Interacción Actor — Sistema |
| :---: | :--- |
| **1** | El **secretario** selecciona una actividad en estado `cerrada` y solicita realizar una modificación excepcional. |
| **2** | El **sistema** advierte de que el acta está cerrada y presenta los datos de la actividad y sus participaciones junto con un campo obligatorio de justificación. |
| **3** | El **secretario** realiza las correcciones necesarias, redacta el motivo de la rectificación y confirma. |
| **4** | El **sistema** valida que la justificación esté cumplimentada y que los datos sean válidos. |
| **5** | El **sistema** guarda los cambios, actualiza el cálculo de créditos en el historial de los alumnos afectados y registra la trazabilidad de la modificación manteniendo el estado `cerrada`. |
| **6** | El caso de uso finaliza y el **sistema** retorna al estado `ACTIVIDAD_CERRADA`. |

#### ⚠️ Flujos Alternativos y Excepciones

| Código | Punto de desviación | Descripción y resolución del sistema |
| :---: | :--- | :--- |
| **`FA-01`** | **Paso 4** *(Justificación vacía o datos inválidos)* | Si el **secretario** intenta guardar la rectificación sin indicar el motivo justificativo obligatorio, el **sistema** bloquea el guardado, muestra un aviso de validación y regresa al **Paso 2**. |
| **`FA-02`** | **Paso 3** *(Cancelación)* | Si el **secretario** cancela antes de confirmar, el **sistema** descarta cualquier cambio, conserva intacta el acta cerrada y retorna a `ACTIVIDAD_CERRADA`. |

---

## 3. Requisitos No Funcionales

Para preservar la seguridad jurídica y académica de las actas cerradas, el caso de uso `modificarActividadCerrada()` está sujeto a los siguientes criterios de calidad:

- **🛡️ Exclusividad y trazabilidad ($100\%$):** Ningún `Organizador` puede invocar esta operación; toda modificación excepcional debe quedar asociada al identificador del `Secretario`, marca temporal y motivo escrito.
- **📐 Recálculo inmediato de historial ($100\%$):** Si se rectifica una calificación (`no apto` a `apto` o viceversa) o un rol, el saldo de créditos `ECTS` del estudiante debe actualizarse automáticamente.

---

## 4. Diagrama de Estados Detallado (`modificarActividadCerrada()`)

El siguiente diagrama modela la lógica interna completa del caso de uso, diferenciando la rectificación auditada (**verde**), la cancelación del secretario (**azul**) y el rechazo por ausencia de motivo obligatorio (**rojo**).

<div align=center>

|![](https://github.com/Silviamontes43/26-27-IdSw1-SDR/blob/main/images/detallarCasosUso/diagramaEstadosModificarActividadCerrada.svg)<hr>[Código fuente](https://github.com/Silviamontes43/26-27-IdSw1-SDR/blob/main/modelosUML/detallarCasoUso/estadosModificarActividadCerrada.puml)|
|:-:|

</div>
