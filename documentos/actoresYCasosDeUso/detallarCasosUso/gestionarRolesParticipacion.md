# 🎭 Especificación de Caso de Uso: `gestionarRolesParticipacion()`
---

## 1. Contexto del Estado del Sistema

El **Diagrama de Contexto** muestra el comportamiento de alto nivel del caso de uso `gestionarRolesParticipacion()`. El sistema parte y retorna al estado estable **`ACTIVIDAD_ABIERTA`**, permitiendo al secretario administrar los roles disponibles dentro de una actividad del catálogo.

<div align=center>

|![](https://github.com/Silviamontes43/26-27-IdSw1-SDR/blob/main/images/detallarCasosUso/contextoGestionarRolesParticipacion.svg)<hr>[Código fuente](https://github.com/Silviamontes43/26-27-IdSw1-SDR/blob/main/modelosUML/detallarCasoUso/contextoGestionarRolesParticipacion.md)|
|:-:|

</div>

---

## 2. Especificación Detallada: `gestionarRolesParticipacion()`

A continuación se detalla el contrato funcional y las reglas de negocio necesarias para administrar los roles de participación de una actividad extracurricular en la plataforma de **Actividades Extracurriculares (UNEATLÁNTICO)**.

### 📋 Ficha Técnica

| Atributo | Descripción |
| :--- | :--- |
| **Caso de Uso** | `gestionarRolesParticipacion()` |
| **Actor Principal** | **Secretario** |
| **Prioridad** | Alta (*Must Have*) |
| **Propósito** | Añadir, modificar o eliminar los roles de participación de una actividad (por ejemplo: participante, capitán, orador, voluntario), especificando los créditos `ECTS` asignados y los requisitos que debe cumplir el alumno. |
| **Precondiciones** | • El usuario está autenticado con el perfil exclusivo `Secretario`.<br>• La actividad seleccionada existe y se encuentra en estado `abierta` (o bajo edición excepcional de actividad cerrada).<br>• El sistema se encuentra en el estado `ACTIVIDAD_ABIERTA`. |
| **Postcondiciones** | • Los roles de participación de la actividad quedan actualizados con el alta, modificación o eliminación efectuada.<br>• Si se modifican los créditos de un rol, se actualizan los créditos de las participaciones abiertas asociadas.<br>• El sistema retorna al estado `ACTIVIDAD_ABIERTA`. |

---

### 🔄 Flujo de Eventos

La interacción sigue estrictamente el vocabulario de requisitos (sin referencias a componentes de interfaz gráfica ni intenciones internas del actor).

#### ✅ Flujo Principal (*Happy Path* — Añadir / Modificar Rol)

| Paso | Interacción Actor — Sistema |
| :---: | :--- |
| **1** | El **secretario** selecciona la operación de añadir un nuevo rol de participación o modificar uno existente dentro de la actividad. |
| **2** | El **secretario** introduce el nombre del rol, los créditos `ECTS` asignados y la descripción de los requisitos de cumplimiento. |
| **3** | El **sistema** verifica que el nombre del rol no esté duplicado dentro de la misma actividad y que los créditos asignados sean mayores que $0$. |
| **4** | El **sistema** registra los cambios del rol en la actividad y actualiza los créditos correspondientes. |
| **5** | El caso de uso finaliza y el **sistema** retorna al estado `ACTIVIDAD_ABIERTA`. |

#### ⚠️ Flujos Alternativos y Excepciones

| Código | Punto de desviación | Descripción y resolución del sistema |
| :---: | :--- | :--- |
| **`FA-01`** | **Paso 1** *(Eliminar rol sin alumnos asignados)* | El **secretario** solicita eliminar un rol existente; el **sistema** verifica que ningún alumno tenga asignado ese rol y que exista más de un rol en la actividad, solicita confirmación y elimina el rol retornando a `ACTIVIDAD_ABIERTA`. |
| **`FA-02`** | **FA-01** *(Rol con alumnos asignados o único rol de la actividad)* | **Regla de negocio:** si el rol tiene algún alumno asignado o es el único rol definido en la actividad, el **sistema** bloquea la eliminación, informa del motivo y retorna a `ACTIVIDAD_ABIERTA`. |
| **`FA-03`** | **Paso 3** *(Nombre duplicado o créditos inválidos)* | Si ya existe otro rol con el mismo nombre en esa actividad o los créditos son $\le 0$, el **sistema** muestra un aviso de validación y regresa al **Paso 2**. |
| **`FA-04`** | **Paso 2 o FA-01** *(Cancelación)* | Si el **secretario** cancela la operación antes de confirmar, el **sistema** descarta los cambios y retorna al estado `ACTIVIDAD_ABIERTA`. |

---

## 3. Requisitos No Funcionales

Para garantizar la integridad de las participaciones de los estudiantes y las reglas del reglamento, el caso de uso `gestionarRolesParticipacion()` está sujeto a los siguientes criterios de calidad:

- **🛡️ Integridad referencial ($100\%$):** El sistema debe impedir la eliminación de roles vinculados a participaciones existentes y asegurar que toda actividad mantenga siempre al menos un rol activo.
- **📐 Precisión de créditos:** Los créditos asignados al rol deben admitir valores decimales (ej. $0.5$, $1.5$ o $2.0$ ECTS) sin errores de redondeo.
- **⚡ Tiempo de respuesta ($< 1\text{ s}$):** El alta, actualización o comprobación de dependencias de un rol debe completarse en menos de un segundo.

---

## 4. Diagrama de Estados Detallado (`gestionarRolesParticipacion()`)

El siguiente diagrama modela la lógica interna completa del caso de uso, diferenciando las operaciones válidas de gestión (**verde**), las cancelaciones del secretario (**azul**) y los bloqueos por reglas de negocio o validación (**rojo**).

<div align=center>

|![](https://github.com/Silviamontes43/26-27-IdSw1-SDR/blob/main/images/detallarCasosUso/diagramaEstadosGestionarRolesParticipacion.svg)<hr>[Código fuente](https://github.com/Silviamontes43/26-27-IdSw1-SDR/blob/main/modelosUML/detallarCasoUso/estadosGestionarRolesParticipacion.md)|
|:-:|

</div>
