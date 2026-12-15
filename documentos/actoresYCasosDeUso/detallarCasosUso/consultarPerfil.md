# 👤 Especificación de Caso de Uso: `consultarPerfil()`
---

## 1. Contexto del Estado del Sistema

El **Diagrama de Contexto** muestra la transición de alto nivel provocada por el caso de uso `consultarPerfil()`. El sistema parte del estado **`INICIO_ABIERTO`** de cualquier actor autenticado (`Usuario`) y transiciona al estado **`PERFIL_ABIERTO`**, mostrando su información institucional y el rol exclusivo activo en la plataforma.

<div align=center>

|![](https://github.com/Silviamontes43/26-27-IdSw1-SDR/blob/main/images/detallarCasosUso/contextoConsultarPerfil.svg)<hr>[Código fuente](https://github.com/Silviamontes43/26-27-IdSw1-SDR/blob/main/modelosUML/detallarCasoUso/contextoConsultarPerfil.puml)|
|:-:|
|![](https://github.com/Silviamontes43/26-27-IdSw1-SDR/blob/main/images/contextoAsignarOrganizador.svg)<hr>[Código fuente](https://github.com/Silviamontes43/26-27-IdSw1-SDR/blob/main/modelosUML/detallarCasoUso/contextoAsignarOrganizador.puml)|
|:-:|
</div>

---

## 2. Especificación Detallada: `consultarPerfil()`

A continuación se detalla el contrato funcional y las reglas de visualización necesarias para consultar los datos de sesión del usuario autenticado en la plataforma de **Actividades Extracurriculares (UNEATLÁNTICO)**.

### 📋 Ficha Técnica

| Atributo | Descripción |
| :--- | :--- |
| **Caso de Uso** | `consultarPerfil()` |
| **Actor Principal** | **Usuario** *(Abstracto: Secretario, Organizador o Alumno)* |
| **Prioridad** | Media (*Should Have*) |
| **Propósito** | Permitir al usuario autenticado visualizar sus datos identificativos institucionales (`dni`, nombre, apellidos, correo electrónico y departamento o titulación) junto con el perfil exclusivo asignado en el sistema (`Secretario`, `Organizador` o `Alumno`). |
| **Precondiciones** | • El usuario ha iniciado sesión previamente en el sistema.<br>• El sistema se encuentra en el estado `INICIO_ABIERTO` (o en cualquier estado autenticado con acceso al menú de perfil). |
| **Postcondiciones** | • El sistema presenta la ficha de perfil institucional del usuario en modo solo lectura.<br>• El sistema transiciona al estado `PERFIL_ABIERTO`. |

---

### 🔄 Flujo de Eventos

#### ✅ Flujo Principal (*Happy Path*)

| Paso | Interacción Actor — Sistema |
| :---: | :--- |
| **1** | El **usuario** solicita consultar su perfil personal. |
| **2** | El **sistema** recupera los datos institucionales vinculados a la sesión autenticada (`dni`, nombre completo, correo institucional y rol exclusivo). |
| **3** | El **sistema** presenta la ficha de información personal y los permisos asociados a su rol en modo de solo lectura. |
| **4** | El caso de uso finaliza y el **sistema** transiciona al estado `PERFIL_ABIERTO`. |

#### ⚠️ Flujos Alternativos y Excepciones

| Código | Punto de desviación | Descripción y resolución del sistema |
| :---: | :--- | :--- |
| **`FA-01`** | **Paso 2** *(Error de recuperación de datos institucionales)* | Si el directorio institucional no responde temporalmente, el **sistema** muestra los datos básicos almacenados en la sesión activa e informa de la incidencia manteniendo el estado `PERFIL_ABIERTO`. |

---

## 3. Requisitos No Funcionales

- **🔒 Integridad de datos institucionales ($100\%$):** Los datos personales (`dni`, correo y rol) provienen del directorio universitario y se muestran en modo estrictamente de solo lectura.
- **⚡ Tiempo de respuesta ($< 1\text{ s}$):** La carga de la ficha de perfil debe resolverse en menos de un segundo.

---

## 4. Diagrama de Estados Detallado (`consultarPerfil()`)

<div align=center>

|![](https://github.com/Silviamontes43/26-27-IdSw1-SDR/blob/main/images/detallarCasosUso/diagramaEstadosConsultarPerfil.svg)<hr>[Código fuente](https://github.com/Silviamontes43/26-27-IdSw1-SDR/blob/main/modelosUML/detallarCasoUso/estadosConsultarPerfil.puml)|
|:-:|

</div>
