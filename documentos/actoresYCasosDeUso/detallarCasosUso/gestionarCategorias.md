# 🗂️ Especificación de Caso de Uso: `gestionarCategorias()`
---

## 1. Contexto del Estado del Sistema

El **Diagrama de Contexto** muestra el comportamiento de alto nivel del caso de uso `gestionarCategorias()`. El sistema parte y retorna al estado estable **`CATEGORIAS_ABIERTO`**, permitiendo al secretario administrar el catálogo reglamentario sin abandonar la vista de gestión.

<div align=center>

|![](https://github.com/Silviamontes43/26-27-IdSw1-SDR/blob/main/images/detallarCasosUso/contextoGestionarCategorias.svg)<hr>[Código fuente](https://github.com/Silviamontes43/26-27-IdSw1-SDR/blob/main/modelosUML/detallarCasoUso/contextoGestionarCategorias.md)|
|:-:|

</div>

---

## 2. Especificación Detallada: `gestionarCategorias()`

A continuación se detalla el contrato funcional y las reglas de negocio necesarias para administrar las categorías oficiales de actividades extracurriculares de la universidad.

### 📋 Ficha Técnica

| Atributo | Descripción |
| :--- | :--- |
| **Caso de Uso** | `gestionarCategorias()` |
| **Actor Principal** | **Secretario** |
| **Prioridad** | Alta (*Must Have*) |
| **Propósito** | Dar de alta, modificar o eliminar las categorías del reglamento universitario (deportes, debate y participación, cultura…) junto con el tope máximo de créditos validables (`ECTS`) en cada una. |
| **Precondiciones** | • El usuario está autenticado con el perfil exclusivo `Secretario`.<br>• El sistema se encuentra en el estado `CATEGORIAS_ABIERTO`. |
| **Postcondiciones** | • El catálogo de categorías queda actualizado con el alta, modificación o eliminación efectuada.<br>• El sistema retorna al estado `CATEGORIAS_ABIERTO` reflejando los cambios realizados. |

---

### 🔄 Flujo de Eventos

La interacción sigue estrictamente el vocabulario de requisitos (sin referencias a componentes de interfaz gráfica ni intenciones internas del actor).

#### ✅ Flujo Principal (*Happy Path* — Alta / Modificación de Categoría)

| Paso | Interacción Actor — Sistema |
| :---: | :--- |
| **1** | El **secretario** selecciona la operación de crear una nueva categoría o modificar una existente. |
| **2** | El **secretario** introduce el nombre de la categoría, su descripción y el tope máximo de créditos validables (`ECTS`). |
| **3** | El **sistema** verifica que el nombre no esté duplicado y que el límite máximo de créditos sea un valor numérico válido mayor que $0$. |
| **4** | El **sistema** registra los datos en el catálogo de categorías. |
| **5** | El caso de uso finaliza y el **sistema** retorna al estado `CATEGORIAS_ABIERTO`. |

#### ⚠️ Flujos Alternativos y Excepciones

| Código | Punto de desviación | Descripción y resolución del sistema |
| :---: | :--- | :--- |
| **`FA-01`** | **Paso 1** *(Eliminar categoría sin actividades)* | El **secretario** solicita eliminar una categoría existente; el **sistema** verifica que no tenga ninguna actividad asociada, solicita confirmación y elimina la categoría definitivamente retornando a `CATEGORIAS_ABIERTO`. |
| **`FA-02`** | **FA-01** *(Categoría con actividades asociadas)* | **Regla de negocio:** si la categoría seleccionada tiene al menos una actividad vinculada, el **sistema** bloquea la eliminación, informa de que existen actividades asociadas y retorna a `CATEGORIAS_ABIERTO`. |
| **`FA-03`** | **Paso 3** *(Nombre duplicado o créditos inválidos)* | Si ya existe otra categoría con el mismo nombre o el tope de créditos es $\le 0$, el **sistema** muestra un aviso de validación y regresa al **Paso 2**. |
| **`FA-04`** | **Paso 2 o FA-01** *(Cancelación)* | Si el **secretario** decide cancelar la operación antes de confirmar, el **sistema** descarta los cambios y retorna a `CATEGORIAS_ABIERTO`. |

---

## 3. Requisitos No Funcionales

Para garantizar la coherencia del reglamento académico y la integridad de los datos, el caso de uso `gestionarCategorias()` está sujeto a los siguientes criterios de calidad:

- **🛡️ Integridad referencial ($100\%$):** El sistema debe impedir tanto a nivel de aplicación como de base de datos el borrado de cualquier categoría que tenga actividades vinculadas.
- **🎯 Precisión decimal:** El tope máximo de créditos validables debe admitir valores decimales (por ejemplo, $3.0$ o $4.5$ ECTS) sin errores de redondeo.
- **⚡ Tiempo de respuesta ($< 1\text{ s}$):** El alta, actualización o comprobación de dependencias de una categoría debe resolverse en menos de un segundo.

---

## 4. Diagrama de Estados Detallado (`gestionarCategorias()`)

El siguiente diagrama modela la lógica interna completa del caso de uso, diferenciando las operaciones de alta/edición y borrado (**verde**), las cancelaciones del secretario (**azul**) y el bloqueo por reglas de negocio o validación (**rojo**).

<div align=center>

|![](https://github.com/Silviamontes43/26-27-IdSw1-SDR/blob/main/images/detallarCasosUso/estadosGestionarCategorias.svg)<hr>[Código fuente](https://github.com/Silviamontes43/26-27-IdSw1-SDR/blob/main/modelosUML/detallarCasoUso/estadosGestionarCategorias.md)|
|:-:|

</div>
