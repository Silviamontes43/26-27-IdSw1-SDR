# ➕ Especificación de Caso de Uso: `crearActividad()`
---

## 1. Contexto del Estado del Sistema

El **Diagrama de Contexto** muestra la transición de alto nivel provocada por el caso de uso `crearActividad()`. El sistema parte y retorna al estado estable **`ACTIVIDADES_ABIERTO`**, permitiendo al secretario dar de alta nuevas actividades en el catálogo oficial del curso.

<div align=center>

|![](https://github.com/Silviamontes43/26-27-IdSw1-SDR/blob/main/images/detallarCasosUso/contextoCrearActividad.svg)<hr>[Código fuente](https://github.com/Silviamontes43/26-27-IdSw1-SDR/blob/main/modelosUML/detallarCasoUso/contextoCrearActividad.md)|
|:-:|

</div>

---

## 2. Especificación Detallada: `crearActividad()`

A continuación se detalla el contrato funcional y las reglas de negocio necesarias para registrar una nueva actividad extracurricular en la plataforma de **Actividades Extracurriculares (UNEATLÁNTICO)**.

### 📋 Ficha Técnica

| Atributo | Descripción |
| :--- | :--- |
| **Caso de Uso** | `crearActividad()` |
| **Actor Principal** | **Secretario** |
| **Prioridad** | Alta (*Must Have*) |
| **Propósito** | Dar de alta una nueva actividad extracurricular en el catálogo oficial indicando sus datos descriptivos, departamento, curso académico, categoría y al menos un rol de participación inicial. |
| **Precondiciones** | • El usuario está autenticado con el perfil exclusivo `Secretario`.<br>• Existe al menos una categoría registrada en el catálogo del sistema.<br>• El sistema se encuentra en el estado `ACTIVIDADES_ABIERTO`. |
| **Postcondiciones** | • La actividad queda registrada en el catálogo en estado `abierta`.<br>• La actividad dispone de al menos un rol de participación asociado con sus créditos y requisitos.<br>• El sistema retorna al estado `ACTIVIDADES_ABIERTO` mostrando la actividad creada. |

---

### 🔄 Flujo de Eventos

La interacción sigue estrictamente el vocabulario de requisitos (sin referencias a componentes de interfaz gráfica ni intenciones internas del actor).

#### ✅ Flujo Principal (*Happy Path*)

| Paso | Interacción Actor — Sistema |
| :---: | :--- |
| **1** | El **secretario** solicita dar de alta una nueva actividad extracurricular. |
| **2** | El **secretario** introduce los datos generales de la actividad: nombre, descripción, departamento, curso académico y categoría asociada. |
| **3** | El **secretario** define al menos un rol de participación inicial especificando su nombre, los créditos `ECTS` asignados y los requisitos de cumplimiento. |
| **4** | El **sistema** verifica que todos los campos obligatorios estén completos, que los créditos del rol sean mayores que $0$ y que exista como mínimo un rol definido. |
| **5** | El **sistema** guarda la actividad en estado `abierta` junto con sus roles iniciales en el catálogo. |
| **6** | El caso de uso finaliza y el **sistema** retorna al estado `ACTIVIDADES_ABIERTO`. |

#### ⚠️ Flujos Alternativos y Excepciones

| Código | Punto de desviación | Descripción y resolución del sistema |
| :---: | :--- | :--- |
| **`FA-01`** | **Paso 4** *(Sin roles de participación definidos)* | **Regla de negocio:** si el secretario intenta guardar la actividad sin haber definido al menos un rol de participación, el **sistema** bloquea el alta, informa de que debe existir mínimo un rol y regresa al **Paso 3**. |
| **`FA-02`** | **Paso 4** *(Datos obligatorios incompletos o inválidos)* | Si falta el nombre, departamento, curso académico, categoría, o si los créditos de algún rol son $\le 0$, el **sistema** señala los datos inválidos y regresa al **Paso 2**. |
| **`FA-03`** | **Paso 2 o 3** *(Cancelación)* | Si el **secretario** decide cancelar el proceso antes de confirmar el alta, el **sistema** descarta la información introducida y retorna al estado `ACTIVIDADES_ABIERTO`. |

---

## 3. Requisitos No Funcionales

Para garantizar la consistencia del catálogo académico desde el momento del alta, el caso de uso `crearActividad()` está sujeto a los siguientes criterios de calidad:

- **🛡️ Atomicidad transaccional ($100\%$):** La creación de la actividad y el registro de su(s) rol(es) inicial(es) deben ejecutarse como una única operación atómica; ante cualquier error, no debe persistirse una actividad sin roles.
- **📐 Precisión de créditos:** Los créditos `ECTS` asociados a cada rol deben admitir valores decimales (ej. $0.5$, $1.5$ o $3.0$ ECTS) sin errores de precisión.
- **⚡ Tiempo de respuesta ($< 1\text{ s}$):** La validación y almacenamiento de la nueva actividad debe completarse en menos de un segundo.

---

## 4. Diagrama de Estados Detallado (`crearActividad()`)

El siguiente diagrama modela la lógica interna completa del caso de uso, diferenciando el flujo exitoso de registro (**verde**), la cancelación por parte del secretario (**azul**) y los bloqueos por incumplimiento de reglas de negocio o datos incompletos (**rojo**).

<div align=center>

|![](https://github.com/Silviamontes43/26-27-IdSw1-SDR/blob/main/images/detallarCasosUso/estadosCrearActividad.svg)<hr>[Código fuente](https://github.com/Silviamontes43/26-27-IdSw1-SDR/blob/main/modelosUML/detallarCasoUso/estadosCrearActividad.md)|
|:-:|

</div>
