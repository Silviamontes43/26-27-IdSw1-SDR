# 🚪 Especificación de Caso de Uso: `cerrarSesion()`
---

## 1. Contexto del Estado del Sistema

El **Diagrama de Contexto** muestra la transición de alto nivel provocada por el caso de uso `cerrarSesion()`. El sistema parte de cualquier vista autenticada activa (**`VISTA_AUTENTICADA`**, como `INICIO_ABIERTO`, `ACTIVIDADES_ABIERTO`, etc.) y, tras finalizar la sesión del usuario, retorna al estado estable **`SESION_CERRADA`**.

<div align=center>

|![](https://github.com/Silviamontes43/26-27-IdSw1-SDR/blob/main/images/detallarCasosUso/contextoCerrarSesion.svg)<hr>[Código fuente](https://github.com/Silviamontes43/26-27-IdSw1-SDR/blob/main/modelosUML/detallarCasoUso/contextoCerrarSesion.md)|
|:-:|

</div>

---

## 2. Especificación Detallada: `cerrarSesion()`

A continuación se detalla el contrato funcional y las condiciones operativas necesarias para finalizar la sesión activa de cualquier miembro de la universidad en la plataforma de **Actividades Extracurriculares (UNEATLÁNTICO)**.

### 📋 Ficha Técnica

| Atributo | Descripción |
| :--- | :--- |
| **Caso de Uso** | `cerrarSesion()` |
| **Actor Principal** | **Usuario** (`Secretario`, `Organizador`, `Alumno`) |
| **Prioridad** | Alta (*Must Have*) |
| **Propósito** | Finalizar la sesión activa del usuario autenticado, invalidar sus credenciales temporales de acceso y devolver la plataforma a la pantalla de inicio de sesión. |
| **Precondiciones** | • El usuario tiene una sesión activa en la plataforma (el sistema se encuentra en cualquier estado autenticado `VISTA_AUTENTICADA`). |
| **Postcondiciones** | • La sesión del usuario queda invalidada y los datos temporales en memoria son eliminados.<br>• El sistema transiciona al estado `SESION_CERRADA`. |

---

### 🔄 Flujo de Eventos

La interacción sigue estrictamente el vocabulario de requisitos (sin referencias a componentes de interfaz gráfica ni intenciones internas del actor).

#### ✅ Flujo Principal (*Happy Path*)

| Paso | Interacción Actor — Sistema |
| :---: | :--- |
| **1** | El **usuario** solicita cerrar su sesión activa desde cualquier vista autenticada de la plataforma. |
| **2** | El **sistema** invalida la sesión actual y elimina los datos temporales asociados al usuario. |
| **3** | El caso de uso finaliza y el **sistema** transiciona al estado `SESION_CERRADA`. |

#### ⚠️ Flujos Alternativos y Excepciones

| Código | Punto de desviación | Descripción y resolución del sistema |
| :---: | :--- | :--- |
| **`FA-01`** | **Paso 1** *(Sesión expirada previamente)* | Si la sesión del usuario ya había caducado por inactividad antes de solicitar el cierre, el **sistema** limpia el estado local y redirige directamente a `SESION_CERRADA` sin generar errores. |

---

## 3. Requisitos No Funcionales

Para garantizar la privacidad y protección de la cuenta del usuario tras abandonar la plataforma, el caso de uso `cerrarSesion()` está sujeto a los siguientes criterios de calidad:

- **🛡️ Invalidación completa ($100\%$):** El identificador o *token* de sesión debe quedar revocado inmediatamente en el servidor, impidiendo su reutilización posterior.
- **🔒 Protección de caché:** Tras ejecutar el cierre de sesión, las vistas protegidas no deben ser accesibles mediante el historial de navegación sin volver a autenticarse.
- **⚡ Tiempo de respuesta ($< 0.5\text{ s}$):** El cierre de sesión y redirección al estado `SESION_CERRADA` debe completarse de forma prácticamente instantánea.

---

## 4. Diagrama de Estados Detallado (`cerrarSesion()`)

El siguiente diagrama modela la lógica interna del caso de uso, diferenciando la finalización normal de la sesión activa (**verde**) y la gestión de una sesión previamente expirada (**azul**).

<div align=center>

|![](https://github.com/Silviamontes43/26-27-IdSw1-SDR/blob/main/images/detallarCasosUso/diagramaEstadosCerrarSesion.svg)<hr>[Código fuente](https://github.com/Silviamontes43/26-27-IdSw1-SDR/blob/main/modelosUML/detallarCasoUso/estadosCerrarSesion.md)|
|:-:|

</div>
