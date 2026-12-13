# 👤 Especificación de Caso de Uso: `asignarOrganizador()`
---

## 1. Contexto del Estado del Sistema

El **Diagrama de Contexto** muestra el comportamiento de alto nivel del caso de uso `asignarOrganizador()`. El sistema parte y retorna al estado estable **`ACTIVIDAD_ABIERTA`**, permitiendo al secretario vincular un usuario con perfil `Organizador` a una actividad del catálogo.

<div align=center>

|![](https://github.com/Silviamontes43/26-27-IdSw1-SDR/blob/main/images/detallarCasosUso/contextoAsignarOrganizador.svg)<hr>[Código fuente](https://github.com/Silviamontes43/26-27-IdSw1-SDR/blob/main/modelosUML/detallarCasoUso/contextoAsignarOrganizador.puml)|
|:-:|

</div>

---

## 2. Especificación Detallada: `asignarOrganizador()`

A continuación se detalla el contrato funcional y las reglas de negocio necesarias para asignar un responsable de gestión a una actividad extracurricular en la plataforma de **Actividades Extracurriculares (UNEATLÁNTICO)**.

### 📋 Ficha Técnica

| Atributo | Descripción |
| :--- | :--- |
| **Caso de Uso** | `asignarOrganizador()` |
| **Actor Principal** | **Secretario** |
| **Prioridad** | Alta (*Must Have*) |
| **Propósito** | Vincular un miembro de la universidad con perfil exclusivo `Organizador` como responsable de gestionar los participantes y validar los requisitos de una actividad extracurricular abierta. |
| **Precondiciones** | • El usuario está autenticado con el perfil exclusivo `Secretario`.<br>• La actividad seleccionada existe y se encuentra en estado `abierta`.<br>• Existen usuarios registrados con el perfil exclusivo `Organizador`.<br>• El sistema se encuentra en el estado `ACTIVIDAD_ABIERTA`. |
| **Postcondiciones** | • El organizador seleccionado queda asignado a la actividad.<br>• La actividad pasa a estar visible en el listado de actividades gestionadas por dicho organizador.<br>• El sistema retorna al estado `ACTIVIDAD_ABIERTA`. |

---

### 🔄 Flujo de Eventos

La interacción sigue estrictamente el vocabulario de requisitos (sin referencias a componentes de interfaz gráfica ni intenciones internas del actor).

#### ✅ Flujo Principal (*Happy Path*)

| Paso | Interacción Actor — Sistema |
| :---: | :--- |
| **1** | El **secretario** solicita asignar un organizador a la actividad abierta. |
| **2** | El **sistema** presenta la relación de usuarios disponibles con el perfil `Organizador`. |
| **3** | El **secretario** selecciona el organizador deseado y confirma la asignación. |
| **4** | El **sistema** verifica que el usuario seleccionado posea el perfil exclusivo `Organizador` y que no esté ya asignado como responsable de esa misma actividad. |
| **5** | El **sistema** registra la vinculación entre el organizador y la actividad. |
| **6** | El caso de uso finaliza y el **sistema** retorna al estado `ACTIVIDAD_ABIERTA`. |

#### ⚠️ Flujos Alternativos y Excepciones

| Código | Punto de desviación | Descripción y resolución del sistema |
| :---: | :--- | :--- |
| **`FA-01`** | **Paso 4** *(Organizador ya asignado a la actividad)* | Si el organizador seleccionado ya figura como responsable de esa actividad, el **sistema** muestra un aviso informativo y regresa al **Paso 2**. |
| **`FA-02`** | **Paso 2** *(No existen organizadores disponibles)* | Si no hay usuarios con el perfil `Organizador` dados de alta en el sistema, el **sistema** informa de la ausencia de organizadores disponibles y retorna al estado `ACTIVIDAD_ABIERTA`. |
| **`FA-03`** | **Paso 3** *(Cancelación)* | Si el **secretario** cancela la selección antes de confirmar, el **sistema** no realiza cambios y retorna al estado `ACTIVIDAD_ABIERTA`. |

---

## 3. Requisitos No Funcionales

Para garantizar el control de permisos y la trazabilidad de responsabilidades sobre cada actividad, el caso de uso `asignarOrganizador()` está sujeto a los siguientes criterios de calidad:

- **🛡️ Control de acceso por rol ($100\%$):** El sistema debe garantizar que únicamente usuarios con perfil exclusivo `Organizador` puedan ser asignados como gestores de una actividad, excluyendo perfiles de `Alumno` o `Secretario`.
- **⚡ Tiempo de respuesta ($< 1\text{ s}$):** La búsqueda de organizadores disponibles y el registro de la asignación deben completarse en menos de un segundo.

---

## 4. Diagrama de Estados Detallado (`asignarOrganizador()`)

El siguiente diagrama modela la lógica interna completa del caso de uso, diferenciando la asignación exitosa (**verde**), la cancelación del secretario (**azul**) y los bloqueos por ausencia de organizadores o asignación duplicada (**rojo**).

<div align=center>

|![](https://github.com/Silviamontes43/26-27-IdSw1-SDR/blob/main/images/detallarCasosUso/diagramaEstadosAsignarOrganizador.svg)<hr>[Código fuente](https://github.com/Silviamontes43/26-27-IdSw1-SDR/blob/main/modelosUML/detallarCasoUso/estadosAsignarOrganizador.puml)|
|:-:|

</div>
